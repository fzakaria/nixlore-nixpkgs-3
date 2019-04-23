From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 13:11:25 +0000
Message-ID: <55413.rc277668308@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277510905@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277510905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277668308
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      description = ''
> +        Group under which ${description} runs.
> +      '';
> +    };
> +
> +    dataFolder = mkOption {
> +      type = str;
> +      default = "/var/lib/bitwarden_rs";

Actually, this option is part of bitwarden_rs's configuration, which I happen to reuse for the service. What trick is there again to work around needing a value from an attribute set to define a default of that attribute set, since that is what made me choose to put them outside the config option.

This produces infinite recursion (I get why, just do not remember how to work around it properly):
```nix
{
  services.bitwarden_rs.config.webVaultFolder = mkIf cfg.config.webVaultEnabled (mkDefault "${pkgs.bitwarden_rs-vault}/share/bitwarden_rs/vault");
}
```

Right now I worked around it with an apply.
```nix
{
  apply = config: config // optionalAttrs (config.webVaultEnabled && !(config ? webVaultFolder)) {
    webVaultFolder = "${pkgs.bitwarden_rs-vault}/share/bitwarden_rs/vault";
  };
}
```

@aanderse So you would suggest to not allow the user to configure the `dataFolder` of bitwarden_rs but always set it to `/var/lib/bitwarden_rs` and have the service always use `StateDirectory = "bitwarden_rs"`?

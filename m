From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Tue, 29 Oct 2019 23:14:23 +0000
Message-ID: <68604.rc340369483@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r340369483
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,184 @@
> [...]
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    warnings = optional (cfg.password != null) "ttyd passwords will be stored as plaintext in the Nix store!";

Warnings should only be used for things that need to be changed, because they are not silencable. I'd recommend removing the `password` option and instead having a `passwordFile` option, which can be implemented somewhat like this (while removing the `--credentials` flag from `args`):
```nix
{
  systemd.services.ttyd = {
    # ...
    script = if cfg.passwordFile != null then ''
      PASSWORD=$(cat ${escapeShellArg cfg.passwordFile})
      ${pkgs.ttyd}/bin/ttyd ${lib.escapeShellArgs args} \
        --credential ${escapeShellArg cfg.user}:"$PASSWORD" \
        ${pkgs.shadow}/bin/login
    else '' ... '';
  };
}
```
And defining `passwordFile` like
```nix
mkOption {
  type = types.nullOr types.path;
  # This prevents accidentally putting a literal path in the store
  apply = value: if value == null then null else toString value;
  description = ''
    File containing the password to use for basic authentication.
    For insecurely putting the password in the globally readable store use
    <literal>pkgs.writeText "ttydpw" "MyPassword"</literal>.
  '';
}
```

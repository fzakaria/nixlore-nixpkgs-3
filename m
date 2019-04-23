From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 04:19:02 +0000
Message-ID: <55413.rc277513191@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277513191
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +    })))));
> +
> +in {
> +  options.services.bitwarden_rs = with types; {
> +    enable = mkEnableOption description;
> +
> +    user = mkOption {
> +      type = str;

This is a bit of a personal taste, but I like to avoid such options when not necessary by doing something like

```nix
let
  user = config.users.users.bitwarden_rs.name;
  group = config.users.groups.bitwarden_rs.name;
in {
  # ...
  config = mkIf cfg.enable {
    users.users.bitwarden_rs.group = group;
    users.bitwarden_rs.murmur = {};

    systemd.services.bitwarden_rs.serviceConfig = {
      User = user;
      Group = group;
    };
    # ...
  };
}
```

This doesn't introduce any additional options, but also doesn't hardcode the user, because it still lets you do this to override it:
```nix
{
  users.users.bitwarden_rs.name = "paul";
}
```

And as a bonus, it alleviates the need for eerie `optional (cfg.user == "bitwarden_rs")` user creation conditions.

Whatever suits you best here.

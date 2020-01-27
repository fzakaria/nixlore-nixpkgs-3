From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Mon, 27 Jan 2020 06:27:04 +0000
Message-ID: <78351.rc371077460@nixpkgs.nixlore.dev>
In-Reply-To: <78351.rc370931285@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.rc370931285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r371077460
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> [...]
> +        Sequence of setup subcommands to feed to `$${cfg.package}/bin/config`
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.lwsmd = {

Tried `DynamicUser` and found that
`chown("/var/lib/pbis/db", 0, 0) = -1 EPERM (Operation not permitted)`
... and it also create new user's home directory.

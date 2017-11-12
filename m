From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutable user eval test
Date: Sun, 12 Nov 2017 20:51:15 +0000
Message-ID: <31034.rc150422999@nixpkgs.nixlore.dev>
In-Reply-To: <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
References: <31034@nixpkgs.nixlore.dev> <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31034#discussion_r150422999
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -557,18 +557,77 @@ in {
> [...]
> -            &&
> -            ((cfg.hashedPassword != null && cfg.hashedPassword != "!")
> -             || cfg.password != null
> -             || cfg.passwordFile != null
> -             || cfg.openssh.authorizedKeys.keys != []
> -             || cfg.openssh.authorizedKeys.keyFiles != [])
> -          ) cfg.users);
> +          (let

IIUC, this assertion can not be accurate if `security.sudo.configFile` is overwritten or `security.sudo.extraConfig` is set. I see two options:
- print a warning if that's the case and do not check anything;
- still check things, but add an explicit "breakglass" option to disable this assertion.

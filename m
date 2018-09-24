From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 12:14:23 +0000
Message-ID: <47159.rc219813438@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc219700475@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc219700475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219813438
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,411 @@
> [...]
> +            mkdir -p ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps
> +            ln -sf ${overrideConfig} ${cfg.home}/config/override.config.php
> +
> +            # Do not create autoconfig if already installed
> +            [ -e ${cfg.home}/config/config.php ] && exit 0
> +
> +            ln -sf ${autoConfig} ${cfg.home}/config/autoconfig.php
> +            chown -R nextcloud:nginx ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps

That's a good idea.  The problem I'm having now is that the tests pass interactively (run with `nix-build nixos/tests/nextcloud.nix -A driver --show-trace -I nixpkgs=.` and running `testScript` on the CLI) but not with `nix-build nixos/tests/nextcloud.nix --show-trace -I nixpkgs=.`.  I'm not sure what that's about.

```
nextcloud# [   21.213558] Nextcloud[575]: {PHP} mkdir(): Read-only file system at /nix/store/6bzrcj4ryhilnz3xsh1l94r5aykybm3w-nextcloud-14.0.0/lib/private/Setup.php#300
nextcloud# [   21.257576] 1jgyw0ca6flrapn5bh55nrrsjwdixk2a-unit-script-nextcloud-setup-start[520]: Set an admin password.
nextcloud# [   21.269205] 1jgyw0ca6flrapn5bh55nrrsjwdixk2a-unit-script-nextcloud-setup-start[520]: Can't create or write into the data directory /nix/store/6bzrcj4ryhilnz3xsh1l94r5aykybm3w-nextcloud-14.0.0/data
nextcloud# [   21.289701] sudo[557]: pam_unix(sudo:session): session closed for user nextcloud
nextcloud# [   21.549481] systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
nextcloud# [   21.554644] systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
```

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Tue, 21 Mar 2017 16:39:53 +0000
Message-ID: <24131.rc107207351@nixpkgs.nixlore.dev>
In-Reply-To: <24131.rc107205492@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev> <24131.rc107205492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#discussion_r107207351
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -225,16 +222,15 @@ in {
> [...]
>        preStart = ''
> -        ${pkgs.coreutils}/bin/mkdir -vp ${cfg.buildbotDir}
> -        ${pkgs.coreutils}/bin/ln -sfv ${masterCfg} ${cfg.buildbotDir}/master.cfg
> +        mkdir -vp ${cfg.buildbotDir}
> +        ln -sfv ${masterCfg} ${cfg.buildbotDir}/master.cfg
> +        rm -fv $cfg.buildbotDir}/buildbot.tac
>          ${cfg.package}/bin/buildbot create-master ${cfg.buildbotDir}
> +        echo "import sys" >> ${cfg.buildbotDir}/buildbot.tac

> Or maybe there's a more native way to get it to spit logs to stdio?

Apparently launching through `twistd` is endorsed and supported. It seems like that might be best here:

```
twistd -n -l - -y ${cfg.buildbotDir}/buildbot.tac
```

instead of `buildbot start` should get us what we want with no .tac shenanigans!

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Fri, 11 Nov 2016 17:19:13 +0000
Message-ID: <19759.rc87624206@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r87624206
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot-master/default.nix b/nixos/modules/services/continuous-integration/buildbot-master/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +      path = cfg.packages;
> +      preStart = ''
> +        ${pkgs.buildbot-ui}/bin/buildbot create-master ${cfg.buildbotDir}
> +        sed -i '/www/,+1 d' ${cfg.buildbotDir}/master.cfg.sample
> +        mv -v ${cfg.buildbotDir}/master.cfg.sample ${cfg.buildbotDir}/master.cfg
> +        echo "c['www'] = dict(port=8010)" >> ${cfg.buildbotDir}/master.cfg
> +        cat ${cfg.buildbotDir}/master.cfg

It seems like it would be nice for master.cfg to exist in the store, to avoid the config from changing without Nix being aware of it (since it'll just overwrite it anyway).

Maybe use `-c` to `create-master` to point it at a master.cfg in the store?

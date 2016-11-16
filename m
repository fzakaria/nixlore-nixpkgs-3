From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Wed, 16 Nov 2016 22:47:05 +0000
Message-ID: <19759.rc88349337@nixpkgs.nixlore.dev>
In-Reply-To: <19759.patch.a4de1df6e01d@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev> <19759.patch.a4de1df6e01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r88349337
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -134,6 +134,7 @@
>    ./services/computing/torque/server.nix
>    ./services/computing/torque/mom.nix
>    ./services/computing/slurm/slurm.nix
> +  ./services/continuous-integration/buildbot-master/default.nix

I'd probably either do ./services/continuous-integration/buildbot/master.nix (and then someday we might get a /worker.nix) or buildbot-master.nix. Most services don't use a default.nix or have supporting files.

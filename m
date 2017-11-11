From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: append install_rpath via patchelf
Date: Sat, 11 Nov 2017 08:08:07 +0000
Message-ID: <31436.rc150378070@nixpkgs.nixlore.dev>
In-Reply-To: <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
References: <31436@nixpkgs.nixlore.dev> <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31436#discussion_r150378070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -9,6 +9,8 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "0qn5hyzvam3rimn7g3671s1igj7fbkwdnf5nc8jr4d5swy25mq61";
>    };
>  
> +  patchPhase = "cat ${./depfixer_patchelf.py} >> mesonbuild/scripts/depfixer.py";

This should probably be in `postPatch` in case we need to add patches in the future.

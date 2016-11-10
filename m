From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 21:10:56 +0000
Message-ID: <20317.rc87486196@nixpkgs.nixlore.dev>
In-Reply-To: <20317.r8097428@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev> <20317.r8097428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#discussion_r87486196
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MAR1D/default.nix b/pkgs/games/MAR1D/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -R ./ $out/
> +    echo "#!/usr/bin/env bash" > $out/bin/MAR1D
> +    echo "cd $out && ./build/MAR1D ${options} >/dev/null 2>&1" >> $out/bin/MAR1D
> +    chmod +x $out/bin/MAR1D

I'm fairly certain this doesn't do what you want. This references the build directory in the final product which won't necessarily be there when you go to run it. I think this should also be handled by the CMake setup hook (in which case you can delete this) but if not you should copy the binary itself into the output directory.

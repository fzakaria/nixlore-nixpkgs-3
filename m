From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 15:23:22 +0000
Message-ID: <87914.rc426273402@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426266039@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426266039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426273402
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

without this custom installPhase there didn't seem to be any binaries in the directory that was is printed in the last line of nix-build:
`/nix/store/8ajb9gy55ms8dfi7hljpz8xg342qggaj-jamulus-3.5.3
➜  nixpkgs git:(submit/jamulus) ✗ ls /nix/store/8ajb9gy55ms8dfi7hljpz8xg342qggaj-jamulus-3.5.3 
➜  nixpkgs git:(submit/jamulus) ✗ 
`

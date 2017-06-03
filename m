From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliza: init at 1.29.2
Date: Sat, 03 Jun 2017 17:43:41 +0000
Message-ID: <26352.rc119991049@nixpkgs.nixlore.dev>
In-Reply-To: <26352.patch.b86eb39a58aa@nixpkgs.nixlore.dev>
References: <26352@nixpkgs.nixlore.dev> <26352.patch.b86eb39a58aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26352#discussion_r119991049
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ qt4 zlib stdenv.cc.cc ]}
> +
> +    wrapProgram $out/bin/aliza-vtkvol \
> +      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ qt4 zlib stdenv.cc.cc libX11 libXt ]}
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.aliza-dicom-viewer.com";

Can you also add a license and a description? Do you want to maintain this package?

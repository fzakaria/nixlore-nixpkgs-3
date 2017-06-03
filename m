From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliza: init at 1.29.2
Date: Sat, 03 Jun 2017 17:46:30 +0000
Message-ID: <26352.rc119991092@nixpkgs.nixlore.dev>
In-Reply-To: <26352.rc119991049@nixpkgs.nixlore.dev>
References: <26352@nixpkgs.nixlore.dev> <26352.rc119991049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26352#discussion_r119991092
X-GitHub-Login: Mounium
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

I couldn't really make out what may be the license based on the website: http://www.aliza-dicom-viewer.com/info/copyright  , should it be free?
As for the other problems, I'm adding those.

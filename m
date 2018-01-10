From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: init at 1.8.0
Date: Wed, 10 Jan 2018 17:25:45 +0000
Message-ID: <33247.rc160745128@nixpkgs.nixlore.dev>
In-Reply-To: <33247.patch.a39b41b7f160@nixpkgs.nixlore.dev>
References: <33247@nixpkgs.nixlore.dev> <33247.patch.a39b41b7f160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33247#discussion_r160745128
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wsjtx/default.nix b/pkgs/applications/misc/wsjtx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    asciidoc asciidoctor autoconf automake cmake docbook_xsl gfortran libtool
> +    texinfo
> +  ];
> +  buildInputs = [ fftw fftwFloat libusb1 qtbase qtmultimedia qtserialport ];
> +
> +  # Composite build has its own patch step after it extracts the inner archives
> +  patchPhase = "cp ${./wsjtx.patch} wsjtx.patch";

using `postPatch` instead still allows one to pass in `patches`

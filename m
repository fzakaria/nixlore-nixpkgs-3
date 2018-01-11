From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: init at 1.8.0
Date: Thu, 11 Jan 2018 08:30:36 +0000
Message-ID: <33247.rc160889960@nixpkgs.nixlore.dev>
In-Reply-To: <33247.rc160745128@nixpkgs.nixlore.dev>
References: <33247@nixpkgs.nixlore.dev> <33247.rc160745128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33247#discussion_r160889960
X-GitHub-Login: lasandell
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

OK, I've added a commit that uses `postPatch` instead of `patchPhase`.

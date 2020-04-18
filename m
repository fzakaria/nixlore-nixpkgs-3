From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pdftools.pdfposter init at 0.7.post1
Date: Sat, 18 Apr 2020 01:32:15 +0000
Message-ID: <82926.rc410539864@nixpkgs.nixlore.dev>
In-Reply-To: <82926.patch.58536f080ccd@nixpkgs.nixlore.dev>
References: <82926@nixpkgs.nixlore.dev> <82926.patch.58536f080ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82926#discussion_r410539864
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfposter/default.nix b/pkgs/development/python-modules/pdfposter/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "pdfposter is much like poster does for Postscript files, but working with PDF.";
> +    homepage = https://gitlab.com/pdftools/pdfposter;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ wamserma ];
> +    platforms = platforms.all;

Please remove this line – this is already set by `buildPythonPackage`

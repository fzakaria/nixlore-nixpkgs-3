From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Sun, 27 May 2018 18:11:45 +0000
Message-ID: <40925.rc191084137@nixpkgs.nixlore.dev>
In-Reply-To: <40925.r123591433@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev> <40925.r123591433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#discussion_r191084137
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoice2data/default.nix b/pkgs/development/python-modules/invoice2data/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.2.93";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1phz0a8jxg074k0im7shrrdfvdps7bn1fa4zwcf8q3sa2iig26l4";
> +  };
> +
> +  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ imagemagick xpdf tesseract ]}" ];

Patching the code is the preferred solution, but this is "ok" as well :)

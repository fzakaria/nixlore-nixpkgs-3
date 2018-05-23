From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Wed, 23 May 2018 21:18:36 +0000
Message-ID: <40925.rc190402221@nixpkgs.nixlore.dev>
In-Reply-To: <40925.r122771094@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev> <40925.r122771094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#discussion_r190402221
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoice2data/default.nix b/pkgs/development/python-modules/invoice2data/default.nix
> @@ -9,15 +9,17 @@ buildPythonPackage rec {
>      sha256 = "0p3ka85n0qmdkrjffvqgcj3pbl002srrlcjdk8pyhhwg6b78d4l7";
>    };
>  
> +  makeWrapperArgs = ["--prefix" "PATH" ":" "${tesseract}/bin/tesseract:${imagemagick}/bin/convert:${xpdf}/bin/pdftotext" ];

This doesn't work, you need to just add the path to packages 'bin' directory, not the executable itself.
For multiple packages, this can also look like this:

```nix
makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ imagemagick tesseract xpdf ]}"];
```

From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 28 Dec 2018 22:14:14 +0000
Message-ID: <44086.rc244417798@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc244165024@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc244165024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244417798
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +      if pyocr.outPath == python.pkgs.pyocr.outPath then
> +        pyocr
> +      else
> +        # The user has provided a custom tesseract derivation that might be
> +        # missing some languages that are required for PyOCR's tests. Disable them to
> +        # avoid build errors.
> +        pyocr.overrideAttrs (attrs: {
> +          doInstallCheck = false;

Fixed in https://github.com/NixOS/nixpkgs/pull/44086/commits/a9b3b217d010d78d67a476be642f48daa7547b0d

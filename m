From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 14:40:25 +0000
Message-ID: <44086.rc244165024@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244165024
X-GitHub-Login: dotlambda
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

```suggestion
          doCheck = false;
```

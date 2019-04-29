From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 29 Apr 2019 09:41:16 +0000
Message-ID: <44086.rc279295977@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc278916458@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc278916458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r279295977
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      pyocr = pyocrWithUserTesseract super;
> +    };
> +  };
> +
> +  django_2_0 = pyPkgs: pyPkgs.django_2_1.overrideDerivation (_: rec {
> +    pname = "Django";
> +    version = "2.0.12";
> +    name = "${pname}-${version}";

For `overrideDerivation` , we have to update `name` manually.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sat, 03 Feb 2018 09:41:17 +0000
Message-ID: <34066.rc165810139@nixpkgs.nixlore.dev>
In-Reply-To: <34066.patch.321406a8315a@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev> <34066.patch.321406a8315a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#discussion_r165810139
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/3/default.nix b/pkgs/development/interpreters/python/pypy/3/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +let
> +  majorVersion = "5.10";
> +  minorVersion = "1";
> +  minorVersionSuffix = "";
> +  pythonVersion = "3.5";
> +  version = "${majorVersion}.${minorVersion}${minorVersionSuffix}";
> +  libPrefix = "pypy${pythonVersion}";
> +  sitePackages = "site-packages";

```
sitePackages = "lib/${libPrefix}/site-packages";
```

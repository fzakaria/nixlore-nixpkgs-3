From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerocool-font: init at 1.0
Date: Fri, 20 Jun 2025 10:58:10 +0000
Message-ID: <416336.rc2158685395@nixpkgs.nixlore.dev>
In-Reply-To: <416336@nixpkgs.nixlore.dev>
References: <416336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416336#discussion_r2158685395
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250620105810.szAP4wSCT9nSFQXxwOfTR-noEGLT47JHt4TehowDUlc@z>

> diff --git a/pkgs/by-name/ze/zerocool_ttf/package.nix b/pkgs/by-name/ze/zerocool_ttf/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    name = "zero_cool.zip";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  unpackPhase = ''
> +    unzip "$src"
> +  '';

How about using `fetchzip`?

```suggestion
  fetchzip,
}:

stdenvNoCC.mkDerivation {
  pname = "zerocool_ttf";
  version = "1.0";

  src = fetchzip {
    url = "https://web.archive.org/web/20250619041906/https://dl.dafont.com/dl/?f=zero_cool";
    hash = "sha256-w9RNgO+kxhoO3HxK+ESrSA6FGljDwJfxo8TIUZzlzpA=";
    extension = "zip";
    stripRoot = false;
  };
```

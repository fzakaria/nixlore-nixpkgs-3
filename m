From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvsq: init at 1.10
Date: Mon, 10 Feb 2020 17:23:55 +0000
Message-ID: <79737.rc377205118@nixpkgs.nixlore.dev>
In-Reply-To: <79737.patch.df7ee19182c5@nixpkgs.nixlore.dev>
References: <79737@nixpkgs.nixlore.dev> <79737.patch.df7ee19182c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79737#discussion_r377205118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cvsq/default.nix b/pkgs/applications/version-management/cvsq/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://www.linta.de/~aehlig/cvsq/cvsq-${version}.tgz";
> +    sha256 = "1a2e5666d4d23f1eb673a505caeb771ac62a86ed69c9ab89c4e2696c2ccd0621";
> +  };
> +
> +  nativeBuildInputs = [makeWrapper ];
> +  buildInputs = [ cvs perl nettools findutils rsync coreutils diffutils];

```suggestion
  buildInputs = [ cvs perl nettools findutils rsync coreutils diffutils ];
```

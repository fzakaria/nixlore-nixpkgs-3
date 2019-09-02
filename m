From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Mon, 02 Sep 2019 10:05:58 +0000
Message-ID: <66390.rc319892421@nixpkgs.nixlore.dev>
In-Reply-To: <66390@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r319892421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +mkDerivation rec {
> +  pname = "mandelbulber2";
> +  version = "2.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "buddhi1980";
> +    repo = "mandelbulber2";
> +    rev = "refs/tags/${version}";

Why not just use

```suggestion
    rev = version;
```

From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convox: init at 20171002150509
Date: Fri, 13 Oct 2017 02:31:17 +0000
Message-ID: <30377.rc144454030@nixpkgs.nixlore.dev>
In-Reply-To: <30377.patch.3f55063c2814@nixpkgs.nixlore.dev>
References: <30377@nixpkgs.nixlore.dev> <30377.patch.3f55063c2814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30377#discussion_r144454030
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convox/default.nix b/pkgs/development/tools/convox/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  };
> +
> +  goPackagePath = "github.com/convox/rack";
> +  subPackages = [ "cmd/convox" ];
> +
> +  src = fetchurl {

You can use `fetchFromGitHub` instead, so import `fetchFromGitHub` instead of `fetchurl` at the top, and:

``` nix
{
  src = fetchFromGitHub {
    owner = "convox";
    repo = "rack";
    rev = version;
    sha256 = "05hxrb36b9fxgid3n43z43k4zw11akn80kggcxkxx4ba3z6pff8q";
  };
}
```

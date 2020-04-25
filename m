From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-anything: fix building with linux kernel 5.6
Date: Sat, 25 Apr 2020 15:51:02 +0000
Message-ID: <85883.rc415088699@nixpkgs.nixlore.dev>
In-Reply-To: <85883.patch.65527129079f@nixpkgs.nixlore.dev>
References: <85883@nixpkgs.nixlore.dev> <85883.patch.65527129079f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85883#discussion_r415088699
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-anything/default.nix b/pkgs/desktops/deepin/deepin-anything/default.nix
> @@ -12,6 +12,13 @@ mkDerivation rec {
>      sha256 = "1kvyffrii4b012f6ld1ih14qrn7gg5cxbdpbkac0wxb22hnz0azm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/0001-linux-5.6.patch?h=packages/deepin-anything-arch";
> +      sha256 = "1pgi1cbbxpi6c9fywi8nd0q6xr9v5zxnrvzqkhcbz34iv509vs7l";
> +    })

```suggestion
      name = "0001-linux-5.6.patch";
      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/0001-linux-5.6.patch?h=packages/deepin-anything-arch";
      sha256 = "1pgi1cbbxpi6c9fywi8nd0q6xr9v5zxnrvzqkhcbz34iv509vs7l";
    })
```

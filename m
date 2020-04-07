From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Tue, 07 Apr 2020 20:17:28 +0000
Message-ID: <84555.rc405085577@nixpkgs.nixlore.dev>
In-Reply-To: <84555.rc405030958@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev> <84555.rc405030958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#discussion_r405085577
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
> @@ -1,37 +1,69 @@
> [...]
> +    glib
> +    gtk2
> +    libxml2
> +    python2
> +    zlib
> +    cairo
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    gtk-mac-integration-gtk2

```
# nix-store --query --tree /nix/store/qflajk99al4hk1893gz6z2m996x6l930-dia-0.97.3.20170622 | grep mac
+---/nix/store/brvfal9n3wi562r98q1rgicxcjlyh7i1-gtk-mac-integration-2.0.8
|   +---/nix/store/brvfal9n3wi562r98q1rgicxcjlyh7i1-gtk-mac-integration-2.0.8 [...]
# nix-store --query --tree /nix/store/jaq7jss0hmlglpsjb4w7bjgp9g7y5rpx-dia-unstable-2020-04-07 | grep mac
#
```

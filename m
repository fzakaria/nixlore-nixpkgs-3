From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.4.0 -> 2.4.1
Date: Sun, 14 Apr 2019 20:03:38 +0000
Message-ID: <59511.rc275171891@nixpkgs.nixlore.dev>
In-Reply-To: <59511.patch.a3b39e2d56eb@nixpkgs.nixlore.dev>
References: <59511@nixpkgs.nixlore.dev> <59511.patch.a3b39e2d56eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59511#discussion_r275171891
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -52,17 +54,21 @@ stdenv.mkDerivation rec {
> [...]
>      "-DWITH_XC_AUTOTYPE=ON"
> +    "-DWITH_XC_UPDATECHECK=OFF"
>      "-DWITH_XC_YUBIKEY=ON"
> -    "-DWITH_XC_KEESHARE=ON"
>    ]
>    ++ (optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
> -  ++ (optional withKeePassHTTP "-DWITH_XC_HTTP=ON")
> +  ++ (optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")

Consider using `optionals`?

```suggestion
  ++ (optionals withKeePassKeeShare [
    "-DWITH_XC_KEESHARE=ON"
    "-DQUAZIP_INCLUDE_DIR=${quazip}/include/quazip"
    "-DQUAZIP_LIBRARIES=${quazip}/lib/libquazip.so"
  ])
```

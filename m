From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: clean up
Date: Fri, 23 Aug 2019 20:47:15 +0000
Message-ID: <67367.rc317296364@nixpkgs.nixlore.dev>
In-Reply-To: <67367.patch.80fbcf2d3328@nixpkgs.nixlore.dev>
References: <67367@nixpkgs.nixlore.dev> <67367.patch.80fbcf2d3328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67367#discussion_r317296364
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -20,29 +20,15 @@ mkDerivation rec {
> [...]
> -    "-DOPENSSL_INCLUDE_DIR=${openssl.dev}/include"
> -    "-DINOTIFY_LIBRARY=${inotify-tools}/lib/libinotifytools.so"
> -    "-DINOTIFY_INCLUDE_DIR=${inotify-tools}/include"
> -  ];
> +  buildInputs = [ qtbase qtwebkit qtkeychain qttools qtwebengine sqlite openssl pcre inotify-tools libcloudproviders ];
>  
>    qtWrapperArgs = [
>      ''--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}''

```suggestion
    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
```

Funny when you author one case that does this and somehow it's used everywhere :smile:

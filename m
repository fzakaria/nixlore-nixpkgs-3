From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ofono: various improvements
Date: Fri, 23 Aug 2019 17:46:43 +0000
Message-ID: <67358.rc317236856@nixpkgs.nixlore.dev>
In-Reply-To: <67358.rc317227159@nixpkgs.nixlore.dev>
References: <67358@nixpkgs.nixlore.dev> <67358.rc317227159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67358#discussion_r317236856
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -37,7 +41,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    configureFlags = [
> -    "--with-dbusconfdir=${placeholder ''out''}/etc/dbus-1/system.d"

Weird, perhaps it's because
```
     --datadir=/etc
```

in `dbus` in nixpkgs. Doesn't look like those lines changed in forever so we should probably update it.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.androidsdk: patch x64 interpreter path of emulator{,-check}
Date: Thu, 01 Nov 2018 07:44:55 +0000
Message-ID: <49564.rc229961222@nixpkgs.nixlore.dev>
In-Reply-To: <49564.rc229903327@nixpkgs.nixlore.dev>
References: <49564@nixpkgs.nixlore.dev> <49564.rc229903327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49564#discussion_r229961222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
> @@ -73,11 +73,12 @@ stdenv.mkDerivation rec {
> [...]
>          --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ glib gtk2 libXtst ]}
>  
> -      # The emulators need additional libraries, which are dynamically loaded => let's wrap them
>  
>        ${stdenv.lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
>          for i in emulator emulator-check
>          do
> +            patchelf --set-interpreter ${stdenv.cc.libc.out}/lib/ld-linux-x86-64.so.2 $i

After thinking about it a bit I think it might be also not necessary because the wrapper already puts the same shared library directory with LD_LIBRARY_PATH into the scope.

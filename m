From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidsdk: Re-add emulator
Date: Wed, 31 Oct 2018 23:46:38 +0000
Message-ID: <49515.rc229903463@nixpkgs.nixlore.dev>
In-Reply-To: <49515.patch.0d6d19edc952@nixpkgs.nixlore.dev>
References: <49515@nixpkgs.nixlore.dev> <49515.patch.0d6d19edc952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49515#discussion_r229903463
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
> @@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
>        ${stdenv.lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
>          for i in emulator emulator-check
>          do
> +            patchelf --set-interpreter ${stdenv.cc.libc.out}/lib/ld-linux-x86-64.so.2 $i
> +            patchelf --set-rpath ${stdenv.cc.cc.lib}/lib64 $i

Was is not possible to set the rpath and interpreter within the same invocation?

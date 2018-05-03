From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 22:54:48 +0000
Message-ID: <39940.rc185957914@nixpkgs.nixlore.dev>
In-Reply-To: <39940.patch.d88a61e43996@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev> <39940.patch.d88a61e43996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#discussion_r185957914
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -3,10 +3,13 @@
>    removefile, libresolv, Libnotify, libplatform, libpthread, mDNSResponder, launchd, libutil, version }:
>  
>  appleDerivation rec {
> -  phases = [ "unpackPhase" "installPhase" ];

Maybe we should get rid of these in the other apple stuff, it can be pretty confusing when stuff like multiple outputs don't work if you don't think of this immediately.

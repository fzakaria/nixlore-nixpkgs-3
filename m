From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Fri, 04 May 2018 02:19:55 +0000
Message-ID: <39940.rc185980103@nixpkgs.nixlore.dev>
In-Reply-To: <39940.rc185957914@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev> <39940.rc185957914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#discussion_r185980103
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -3,10 +3,13 @@
>    removefile, libresolv, Libnotify, libplatform, libpthread, mDNSResponder, launchd, libutil, version }:
>  
>  appleDerivation rec {
> -  phases = [ "unpackPhase" "installPhase" ];

That's good to know! Occasionally it's necessary, for instance when a Makefile exists, but I'll just remove all of them & see what breaks.

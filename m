From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: separateDebugInfo
Date: Sat, 19 Dec 2026 13:16:57 +0000
Message-ID: <604611.rc4988022112@nixpkgs.nixlore.dev>
In-Reply-To: <604611.rc4987910596@nixpkgs.nixlore.dev>
References: <604611@nixpkgs.nixlore.dev> <604611.rc4987910596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604611#discussion_r4988022112
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219131657.1dMKaqdKKTgbmGxrbEG-1qghs_Be8PS-vN4eZ9oj6HQ@z>

> diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
> @@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  separateDebugInfo = true;

This should not have any effect on runtime performance all this pretty much does move the symbols we normally discard when stripping into a separate output called debug, so that they can later be used by GDB and other to help debug issues.

The build time should also only increase by a minimal amount it takes to copy those into the new output.

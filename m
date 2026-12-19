From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: separateDebugInfo
Date: Sat, 19 Dec 2026 14:51:34 +0000
Message-ID: <604611.rc4988394689@nixpkgs.nixlore.dev>
In-Reply-To: <604611.rc4987910596@nixpkgs.nixlore.dev>
References: <604611@nixpkgs.nixlore.dev> <604611.rc4987910596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604611#discussion_r4988394689
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
> @@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  separateDebugInfo = true;

This will not cause them to be distributed to anyone who does not have `environment.enableDebugInfo = true` set in their nixos config or explicitly includes the `debug` output.

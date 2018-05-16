From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Wed, 16 May 2018 17:39:15 +0000
Message-ID: <40393.rc188711943@nixpkgs.nixlore.dev>
In-Reply-To: <40393.rc187785082@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.rc187785082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r188711943
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -1,14 +1,18 @@
>  { stdenv, appleDerivation }:
>  
>  appleDerivation {
> -  preConfigure = "cd libiconv";
> +  preConfigure = "cd libiconv" #TODO: This `cd` should be in postUnpack, not preConfigure; otherwise, autoreconfHook breaks

@Ericson2314 I should switch this from `stdenv.hostPlatform != stdenv.buildPlatform` to something like `hostPlatform.isDarwin` or something, right?

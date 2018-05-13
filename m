From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Sun, 13 May 2018 06:02:42 +0000
Message-ID: <40393.rc187789832@nixpkgs.nixlore.dev>
In-Reply-To: <40393.rc187785082@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.rc187785082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r187789832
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

@Ericson2314 So I should remove this `preConfigure` entirely?

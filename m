From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Sun, 21 Jul 2019 19:19:05 +0000
Message-ID: <65213.rc305631968@nixpkgs.nixlore.dev>
In-Reply-To: <65213.rc305630305@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev> <65213.rc305630305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#discussion_r305631968
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -53,6 +53,14 @@ self: super: let
>  
>  in {
>    stdenv = foldl (flip id) super.stdenv staticAdapters;
> +  gcc49Stdenv = foldl (flip id) super.gcc49Stdenv staticAdapters;

I expected that as well, but after adding the first patch the packages from my overlay didn't pick up the static attribute. I had to add these to get a correct build.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Sun, 21 Jul 2019 18:29:39 +0000
Message-ID: <65213.rc305630305@nixpkgs.nixlore.dev>
In-Reply-To: <65213.patch.bb71bb15ce30@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev> <65213.patch.bb71bb15ce30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#discussion_r305630305
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -53,6 +53,14 @@ self: super: let
>  
>  in {
>    stdenv = foldl (flip id) super.stdenv staticAdapters;
> +  gcc49Stdenv = foldl (flip id) super.gcc49Stdenv staticAdapters;

I'll have to test this, but I had hoped that these would get the static flags as well. They should all just extend the ```super.stdenv``` attr, but their may be some issue with. There might be some late binding that needs to happen though.

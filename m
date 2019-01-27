From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Git-Town Package
Date: Sun, 27 Jan 2019 21:40:52 +0000
Message-ID: <54732.rc251256543@nixpkgs.nixlore.dev>
In-Reply-To: <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev> <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732#discussion_r251256543
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -0,0 +1,18 @@
> +let 
> +  sha_hash = (import ./sha.nix);
> +  version = (import ./version.nix);
> +in
> +
> +{ stdenv, fetchurl, go}:
> +
> +  stdenv.mkDerivation {

please use buildGoPackage instead of custom builder. https://nixos.org/nixpkgs/manual/#sec-language-go
This enable all sorts of niceties, see https://github.com/NixOS/nixpkgs/issues/52469

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added package for dehydrated.
Date: Tue, 18 Oct 2016 16:50:50 +0000
Message-ID: <19651.rc83899658@nixpkgs.nixlore.dev>
In-Reply-To: <19651.patch.b73c036314de@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev> <19651.patch.b73c036314de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651#discussion_r83899658
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, bash, curl, openssl, makeWrapper, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  name = "dehydrated-0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lukas2511";
> +    repo = "dehydrated";
> +    rev = "ec49a4433b48a7bc8f178d06dad3f55cff24bdf3";

Please create a new `version` attribute in the `mkDerivation` call and re-use it in `name` and for a tag in `rev` instead of a commit hash.

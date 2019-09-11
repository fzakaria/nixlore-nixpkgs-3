From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Wed, 11 Sep 2019 01:19:03 +0000
Message-ID: <68263.rc323024903@nixpkgs.nixlore.dev>
In-Reply-To: <68263.rc322007268@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.rc322007268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r323024903
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchzip, jdk, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "micronaut-${version}";
> +  version = "1.2.1";
> +  src = fetchzip {

Does fetchFromGitHub get the zip file? I really just need to get the zip and install it. Is fetchzip really not allowed here? It seems like the best solution to getting a zip file and unzip it. This is what I have done in other packages like visualvm and jbake.

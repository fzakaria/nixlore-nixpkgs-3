From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sat, 28 Apr 2018 10:58:26 +0000
Message-ID: <39482.rc184849728@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r184849728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "meguca-unstable-2018-04-25";
> +
> +  src = fetchgit {
> +    url = "https://github.com/bakape/meguca.git";
> +    rev = "4961e76743fc22c002fcf8f1bc8f77bbe73b2623";
> +    sha256 = "055m323s5vki6dg77mm8sfj88ymh46bjckx8w474gyx5q59jprgp";
> +    fetchSubmodules = false;

If you are not using fetchSubmodules, you can use `fetchFromGitHub` as well.

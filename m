From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Fri, 22 Jun 2018 08:09:03 +0000
Message-ID: <42345.rc197369994@nixpkgs.nixlore.dev>
In-Reply-To: <42345.patch.47558d9e04b8@nixpkgs.nixlore.dev>
References: <42345@nixpkgs.nixlore.dev> <42345.patch.47558d9e04b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42345#discussion_r197369994
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
> @@ -22,10 +23,13 @@ buildPythonPackage rec {
> [...]
> -    url = "https://github.com/alpernebbi/git-annex-adapter/commit/9f64c4b99cae7b681820c6c7382e1e40489f4d1e.patch";
> -    sha256 = "1hbw8651amjskakvs1wv2msd1wryrq0vpryvbispg5267rs8q7hp";
> -  };
> +  patches = [
> +    ./not-a-git-repo-testcase.patch
> +    (fetchpatch {
> +      url = "https://github.com/alpernebbi/git-annex-adapter/commit/9f64c4b99cae7b681820c6c7382e1e40489f4d1e.patch";
> +      sha256 = "1hbw8651amjskakvs1wv2msd1wryrq0vpryvbispg5267rs8q7hp";

the sha256 will be different

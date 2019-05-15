From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g2o: init at 2019-04-07
Date: Wed, 15 May 2019 16:39:54 +0000
Message-ID: <61344.rc284348703@nixpkgs.nixlore.dev>
In-Reply-To: <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
References: <61344@nixpkgs.nixlore.dev> <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61344#discussion_r284348703
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/g2o/default.nix b/pkgs/development/libraries/g2o/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, eigen, suitesparse }:
> +
> +stdenv.mkDerivation {
> +  pname = "g2o-unstable";

After doing a quick search it appears most packages put the `-unstable` bit in the version, like so:
```
pname = "g2o";
version = "unstable-2019-04-07";
```

That being said... the nixpkgs manual explicitly says that the version string should start with a digit. I'm guessing the manual needs to be updated to reflect changes since `pname` became standard.

How about you go with what I've mentioned above.

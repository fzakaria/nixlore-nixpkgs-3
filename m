From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4rie: init at 20150908
Date: Sat, 14 Apr 2018 07:46:44 +0000
Message-ID: <38797.rc181545136@nixpkgs.nixlore.dev>
In-Reply-To: <38797.rc181157349@nixpkgs.nixlore.dev>
References: <38797@nixpkgs.nixlore.dev> <38797.rc181157349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38797#discussion_r181545136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4rie/default.nix b/pkgs/development/libraries/science/math/m4rie/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromBitbucket {
> +    owner = "malb";
> +    repo = "m4rie";
> +    rev = "release-${version}";
> +    sha256 = "0r8lv46qx5mkz5kp3ay2jnsp0mbhlqr5z2z220wdk73wdshcznss";
> +  };
> +
> +  doCheck = true;

Maybe that's because `make check` has already been run, but it shouldn't. Let's stay with `make check` then.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:23:39 +0000
Message-ID: <37784.rc178746723@nixpkgs.nixlore.dev>
In-Reply-To: <37784.patch.8cd264f53f17@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev> <37784.patch.8cd264f53f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#discussion_r178746723
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marisa-trie/default.nix b/pkgs/development/python-modules/marisa-trie/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1n4pxnaranbh3x2fcqxwh8j1z2918vy7i4q1z4jn75m9rkm5h8ia";
> +  };
> +
> +  meta = with lib; {
> +    description = "Static memory-efficient Trie-like structures for Python (2.x and 3.x) based on marisa-trie C++ library.";

Please explain the difference between this and `pythonPackages.marisa` in `longDescription`:

> There are official SWIG-based Python bindings included in C++ library distribution; this package provides alternative Cython-based pip-installable Python bindings.

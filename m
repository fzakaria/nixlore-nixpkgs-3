From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txaio: 2.7.1 fixes
Date: Tue, 30 May 2017 06:36:05 +0000
Message-ID: <26224.rc119020477@nixpkgs.nixlore.dev>
In-Reply-To: <26224.patch.79830172b5ca@nixpkgs.nixlore.dev>
References: <26224@nixpkgs.nixlore.dev> <26224.patch.79830172b5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26224#discussion_r119020477
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
> @@ -1,23 +1,27 @@
> [...]
> +    sha256 = "1lmllmjjsqzl3w4faq2qhlgkaqn1yn1m7d99k822ib7qgz18bsly";
> +  };
> +
>    buildInputs = [ pytest mock ];
> +
>    propagatedBuildInputs = [ six twisted ];
>  
> +  patchPhase = ''

~~if you override the patchPhase, you remove the test runner. Use `postPatch` here instead because you patch code.~~ (Somehow I keep reading `checkPhase` instead of `patchPhase`...)

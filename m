From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sun, 15 Apr 2018 11:03:34 +0000
Message-ID: <38794.rc181578626@nixpkgs.nixlore.dev>
In-Reply-To: <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev> <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#discussion_r181578626
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/brial/default.nix b/pkgs/development/libraries/science/math/brial/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [
> +    boost
> +    m4ri
> +    gd
> +  ];
> +
> +  configureFlags = [
> +    "--with-boost-unit-test-framework=no" # boost-test is not packaged

Testing would probably reduce the necessary maintenance effort. So if it isn't too difficult, I'd suggest packaging `boost-test` and adding `doCheck = true`.

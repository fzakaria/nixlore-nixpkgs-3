From: "jdagilliland" <jdagilliland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebayes: init at 1.1.0
Date: Thu, 22 Dec 2016 00:06:37 +0000
Message-ID: <21225.rc93545229@nixpkgs.nixlore.dev>
In-Reply-To: <21225.rc93144012@nixpkgs.nixlore.dev>
References: <21225@nixpkgs.nixlore.dev> <21225.rc93144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21225#discussion_r93545229
X-GitHub-Login: jdagilliland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/freebayes/default.nix b/pkgs/applications/science/biology/freebayes/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "39e5e4bcb801556141f2da36aba1df5c5c60701f";
> +    sha256 = "0xb8aicb36w9mfs1gq1x7mcp3p82kl7i61d162hfncqzg2npg8rr";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ cmake gcc zlib ];
> +
> +  builder = ./builder.sh;

The problem with the default phases was not what was missing, but the fact that the default builder tried to build it as though completely governed by CMake. So specifying those steps per-phase didn't seem to solve the problem.

Perhaps a more appropriate solution would be for me to just specifiy
```
phases = [ unpackPhase buildPhase installPhase ];
```
and rewrite the installPhase (because the Makefile hard-codes `/usr/local/bin`).
To me as a beginner it just seemed simpler to write a `./builder.sh`.

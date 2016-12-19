From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebayes: init at 1.1.0
Date: Mon, 19 Dec 2016 23:37:31 +0000
Message-ID: <21225.rc93144012@nixpkgs.nixlore.dev>
In-Reply-To: <21225.patch.9d9bd459970e@nixpkgs.nixlore.dev>
References: <21225@nixpkgs.nixlore.dev> <21225.patch.9d9bd459970e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21225#discussion_r93144012
X-GitHub-Login: mdaiter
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

Is the builder.sh necessary? Could you include all of the build steps inside of the nix expression?

Seems like (in `builder.sh`) lines 9-11 are the `installPhase`, 7 is the default build command, and 5 could be in placed in between the buildPhase and the configurePhase.

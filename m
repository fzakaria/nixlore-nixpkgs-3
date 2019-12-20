From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #75946 from davidtwco/computecpp-init
Date: Fri, 20 Dec 2019 10:35:35 +0000
Message-ID: <75946.rc360316062@nixpkgs.nixlore.dev>
In-Reply-To: <75946.patch.853372bfaf55@nixpkgs.nixlore.dev>
References: <75946@nixpkgs.nixlore.dev> <75946.patch.853372bfaf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75946#discussion_r360316062
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/computecpp/default.nix b/pkgs/development/compilers/computecpp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    stripRoot = true;
> +  };
> +
> +  dontStrip = true;
> +
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +
> +  patchPhase = let

Fixing the binaries should be done in the fixupPhase. Instead overwriting the whole fixupPhase I would put it in  `postFixup`.

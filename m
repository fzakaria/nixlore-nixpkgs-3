From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Tue, 23 Jul 2019 18:40:30 +0000
Message-ID: <64565.rc306473672@nixpkgs.nixlore.dev>
In-Reply-To: <64565.rc306466273@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.rc306466273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r306473672
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  patches = [ add-apocrypha ];
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder ''out''}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Fetching the Makefile-tweaking patch doesn't actually strike me as being desirable here, though.  The patch that I've fetched is the only interesting addition that the fork makes; using my own `installPhase` here actually seems a bit cleaner.

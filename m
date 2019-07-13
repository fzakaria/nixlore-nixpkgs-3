From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-upfetch: init at 0.1.0
Date: Sat, 13 Jul 2019 10:39:21 +0000
Message-ID: <56311.rc303200694@nixpkgs.nixlore.dev>
In-Reply-To: <56311.rc259637348@nixpkgs.nixlore.dev>
References: <56311@nixpkgs.nixlore.dev> <56311.rc259637348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56311#discussion_r303200694
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-upfetch/default.nix b/pkgs/tools/package-management/nix-upfetch/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    a2x -f manpage doc/nix-upfetch.1.asciidoc
> +  '';
> +
> +  installPhase = ''
> +    lib=$out/lib/${pname}

I think one reason might be that most of that code in `installPhase` could remain upstream. I get that it seems silly to you as you are upstream... but keeping code like that upstream wherever possible is the NixOS way.

We're so close on this PR. It would be nice to see it to completion.

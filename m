From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Fri, 09 Jul 2021 15:50:59 +0000
Message-ID: <82131.rc667050045@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc666846524@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc666846524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r667050045
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -0,0 +1,347 @@
> [...]
> +    noCC = true;
> +    dontBuild = true;
> +    installPhase = ''
> +      mkdir -p "$out/bin" "$man/share/man"
> +      mv "$BSDSRCDIR/${path}/lorder.sh" "$out/bin/lorder"
> +      chmod +x "$out/bin/lorder"
> +      mv "$BSDSRCDIR/${path}/lorder.1" "$man/share/man"
> +      exit 0;

Oh this is WIP as hell and full of old garbage and half-done rebases.

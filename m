From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Sun, 24 Feb 2019 02:03:04 +0000
Message-ID: <56197.rc259600192@nixpkgs.nixlore.dev>
In-Reply-To: <56197.rc259448076@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev> <56197.rc259448076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#discussion_r259600192
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -151,4 +148,7 @@ in {
>      };
>    };
>  
> +  unbound = super.unbound.override {
> +    static = true;

Yeah it’s inconsistent… enableStatic usually implies that you should build static libraries. In this case the static is needed for building the binaries statically. That’s the distinction i’ve arrived at between the two.

Now that i think about it, these aren’t really needed for this pr so i could leave them out.

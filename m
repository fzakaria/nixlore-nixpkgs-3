From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add plotinus and module
Date: Tue, 13 Feb 2018 21:26:22 +0000
Message-ID: <34919.rc168006172@nixpkgs.nixlore.dev>
In-Reply-To: <34919.patch.16fa6f59f77f@nixpkgs.nixlore.dev>
References: <34919@nixpkgs.nixlore.dev> <34919.patch.16fa6f59f77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919#discussion_r168006172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plotinus.nix b/nixos/tests/plotinus.nix
> @@ -0,0 +1,27 @@
> +import ./make-test.nix ({ pkgs, ... }: {
> +  name = "plotinus";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ samdroid-apps ];

Maybe use `pkgs.plotinus.meta.maintainers`?

From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Thu, 24 Dec 2026 17:03:36 +0000
Message-ID: <606511.rc5048520331@nixpkgs.nixlore.dev>
In-Reply-To: <606511.rc5048308072@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev> <606511.rc5048308072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#discussion_r5048520331
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224170336.kgpPnMU6MadGfCupD770NvBqrJx2PGbXYJ1dvmYHK44@z>

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -74,4 +74,19 @@ buildEnv (finalAttrs: {
>  
>      withPackages = f': recurse (ps: installedExtensions ++ f' ps);
>    };
> +
> +  meta = postgresql.meta // {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

Yeah, this makes more sense. I'll apply it in a bit, thanks.

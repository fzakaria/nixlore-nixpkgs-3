From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 09:46:47 +0000
Message-ID: <16654.rc97959139@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97946349@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97946349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97959139
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/permissions-wrapper.c b/nixos/modules/security/permissions-wrappers/permissions-wrapper.c
> @@ -0,0 +1,224 @@
> [...]
> +
> +// The SOURCE_PROG and WRAPPER_DIR macros are supplied at compile time
> +// for a security reason: So they cannot be changed at runtime.
> +static char * sourceProg = SOURCE_PROG;
> +static char * wrapperDir = WRAPPER_DIR;
> +
> +// Make sure we have the WRAPPER_TYPE macro specified at compile
> +// time...

@7c6f434c I think I'm confused by your question:

> Why not have a single binary to copy as needed?

Are you asking why are we producing a binary-per wrapper instead of having a single? It felt safer to me to statically specify the source program path instead of reading it from a companion `.real` file. It also feels more idiomatic to Nix IMHO.

I think I had more reasons when I wrote it too but can't remember them all now. The above justification is the one I remember the clearest though.

> So, what will setcap wrapper do wrong if it is used as setuid wrapper?

I'm confused, could you rephrase your question?

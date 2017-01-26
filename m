From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 08:21:58 +0000
Message-ID: <16654.rc97946349@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97946349
X-GitHub-Login: 7c6f434c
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

Is there any reason to insist on `WRAPPER_SETUID` being explicitly set? `wrapperType` is not used anywhere anyway. I am not even sure that the problems from using setcap wrapper as a setuid wrapper can actually happen (we won't be setting any capabilities on an already-setuid file, right?)

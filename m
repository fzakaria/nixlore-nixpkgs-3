From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 10:03:37 +0000
Message-ID: <16654.rc97961889@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97946349@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97946349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97961889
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

It also means increasing chances that something is unfetchable from the binary cache for a relatively natural system configuration.

As for the second question — I just ask whether you could just check for ability to change capability set instead of compiling the file differently.

Also, not setting any of the setuid/setcap options is a run-time error. If you really want to go this way, please make it a compile-time error at least.

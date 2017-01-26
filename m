From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 10:30:01 +0000
Message-ID: <16654.rc97966313@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97946349@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97946349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97966313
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

Do you think that may be a problem with these programs? By unfetchable are you talking about a cache miss or something else? So far, my use of the setcap-wrapper work in production hasn't revealed any unexpected cache misses...

That's a good point. I think the only way to do it would be to check _if_ there are capabilities set on the file. If so, raise them, otherwise do nothing with the capabilities. It's late here so I'll think on this a bit more tomorrow but that does feel cleaner to me.

Thanks for pointing out the run-time error. I've switched that to use the `#error` directive.

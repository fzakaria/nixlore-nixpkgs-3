From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Sat, 30 Dec 2017 18:18:47 +0000
Message-ID: <33139.rc159126615@nixpkgs.nixlore.dev>
In-Reply-To: <33139.rc159115962@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev> <33139.rc159115962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#discussion_r159126615
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
> @@ -0,0 +1,150 @@
> [...]
> +#include <glib/gstdio.h>
> +
> +#include <errno.h>
> +#include <sched.h>
> +#include <unistd.h>
> +
> +#define g_perr(s, err) g_error("%s#L%d: %s: %s", __func__, __LINE__, s, g_strerror(err))
> +#define g_perrno(s) g_perr(s, errno)

Sure, and names themselves are misleading (`perror` doesn't abort). I've pushed a new version with `fail` and `fail_if` macros: I think that separates concerns much better than previously used error macros, and names are much more straightforward. `fail_if` also cuts some boilerplate.

From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: introduce imap0, imap1
Date: Mon, 03 Jul 2017 22:57:34 +0000
Message-ID: <25543.rc125365631@nixpkgs.nixlore.dev>
In-Reply-To: <25543.patch.54a81c88aaa5@nixpkgs.nixlore.dev>
References: <25543@nixpkgs.nixlore.dev> <25543.patch.54a81c88aaa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25543#discussion_r125365631
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -77,15 +77,30 @@ rec {
> [...]
> +  /* deprecated:
> +
> +     For historical reasons, imap has an index starting at 1.
> +
> +     But for consistency with the rest of the library we want an index
> +     starting at zero.
> +  */
> +  imap = imap1;

nit: move it to `lib/deprecated.nix`

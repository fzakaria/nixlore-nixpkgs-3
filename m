From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Deprecate `overrideScope` in lieu of `overrideScope'` taking arguments in the conventional order
Date: Sun, 23 Sep 2018 18:41:56 +0000
Message-ID: <47238.rc219707618@nixpkgs.nixlore.dev>
In-Reply-To: <47238@nixpkgs.nixlore.dev>
References: <47238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47238#discussion_r219707618
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -247,6 +247,28 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> +     <varname>overrideScipe</varname>. That <varname>overrideScope</varname>
> +     now takes a function with parameters in the opposite order: <literal>self:
> +     super: { … }</literal> now whereas it was <literal>super: self: { …
> +     }</literal> before. This brings makes it consistent with everything else
> +     related to <literal>super: self: { … }</literal> overrides, including
> +     even the other more common implementations of
> +     <varname>overrideScope</varname> used in the Haskell infrastructure and
> +     other language-specific infrastructures. The most prominant uses of

Minor issue: s/prominant/prominent

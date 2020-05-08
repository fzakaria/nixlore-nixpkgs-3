From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dovecot plugin for Full Text Search (FTS) with Xapian
Date: Fri, 08 May 2020 22:26:16 +0000
Message-ID: <78780.rc422403412@nixpkgs.nixlore.dev>
In-Reply-To: <78780.patch.8be7358384ac@nixpkgs.nixlore.dev>
References: <78780@nixpkgs.nixlore.dev> <78780.patch.8be7358384ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78780#discussion_r422403412
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix b/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  configureFlags = [
> +    "--with-dovecot=${dovecot}/lib/dovecot"
> +    "--without-dovecot-install-dirs"
> +    "--with-moduledir=$(out)/lib/dovecot"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/grosjo/fts-xapian;

URLs should be quoted per RFC45.

https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md

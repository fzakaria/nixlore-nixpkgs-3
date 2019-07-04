From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where did mysqldump go?
Date: Thu, 04 Jul 2019 14:19:04 +0000
Message-ID: <64132.c508498801@nixpkgs.nixlore.dev>
In-Reply-To: <64132@nixpkgs.nixlore.dev>
References: <64132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64132#issuecomment-508498801
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think so. Because of https://github.com/NixOS/nixpkgs/commit/b94559dc7f88d52faf4b48ef94fd2837941fd13e the `mysql` attribute is a derivation by itself, so the tooling won't look inside it for other derivations.

With the way the package has been split now, this arrangement is rather unfortunate. We could turn `mariadb` into a package set instead, but that means finding all existing uses of `mysql` and replacing them with `mysql.server` or `mysql.client` (or both) as necessary.

I guess the other option is to create new `mariadb-client` and `mysql-client` top-level attributes.

@vcunat ?

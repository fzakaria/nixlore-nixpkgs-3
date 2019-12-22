From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix cargoSha256 (again)
Date: Sun, 22 Dec 2019 13:45:45 +0000
Message-ID: <76060.c568263537@nixpkgs.nixlore.dev>
In-Reply-To: <76060@nixpkgs.nixlore.dev>
References: <76060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76060#issuecomment-568263537
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow really? That seems really odd, because I thought Cargo.lock was
> intentionally and explicitly excluded from dependencies.

Yep.  You can confirm yourself by building rsClock.cargoDeps before that
commit was merged from staging-next, and after, and comparing with
diffoscope.

It might not be that Cargo.lock specifically is now included, though.
Maybe there was some other change to inclusion logic made that just
happened to manifest as Cargo.lock beginning to be included in this
case.

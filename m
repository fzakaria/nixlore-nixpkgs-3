From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge nixpkgs.config.perlPackageOverrides
Date: Thu, 18 Aug 2016 18:53:42 +0000
Message-ID: <17148.c240820769@nixpkgs.nixlore.dev>
In-Reply-To: <17148@nixpkgs.nixlore.dev>
References: <17148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17148#issuecomment-240820769
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have a particular use case in mind?

I do. I've building stuff on top of nixpkgs (a set of modules) which overrides some packages.
Users of that stuff (me for example) might want to override packages further for hot-fixing, experimenting, etc. It's like avoiding vendor lock-in :-) This works perfectly for `pkgs`, but does not yet for `perlPackageOverrides`.

I'd like to have this scheme transparent and intuitive (well, if you know how modules are merged)
`nixpkgs -> nixpkgs' -> nixpkgs'' ... -> deployment`

In particular, I've added a couple of Perl packages which are not in upstream nixpkgs yet (`nixpkgs'`). But for now it's impossible to override just one of them in `nixpkgs''`, because `perlPackageOverrides` gets replaced on each stage.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Tue, 14 Oct 2014 08:23:46 +0000
Message-ID: <4493.c59006378@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-59006378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, It's what we all want.
for me, user environment include:
- applications(or packages): xterm, openbox...
- profiles(or environment, settings): theme, input-method...
- session: a fully configured desktop environment, may include user services etc.

IMO, this PR is not clean, and may be unnecessary.
As mention by edwtjo, what you want can be done without touch nixpkgs,
by using evalModules like `nix-rehash`.
Applications modules like vim better managed yourself, decentralized
to reduce the overhead of nixpkgs.
Profiles modules should go into nixpkgs, to solve the problems like gtk3 apps.

https://github.com/kiberpipa/nix-rehash/blob/master/nix-services/default.nix

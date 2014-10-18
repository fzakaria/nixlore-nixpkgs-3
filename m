From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Sat, 18 Oct 2014 10:18:17 +0000
Message-ID: <4493.c59606315@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-59606315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after some thinking, I hover `callPackageModule` more.
a package module is self-contained, refer other modules by `imports`, 
we can easily host a collections of package modules out of nixpkgs.

@ts468, in the approach you show,  all modules evaluated by a single `evalModules` call, just like NixOS.
I'm afraid this is inconvenient, we have to maintain `modules-list.nix` for all packages,
and have to be careful not introduce unwanted packages to user.

@nbp, yeah, the xterm.nix is only a example, ideally I'll use `builtins.toXML` and `xsltproc` to transform config.xterm to XResources :)
IMO, for user environment as a whole contain both packages and configurations,
selecting and configuring means the same thing.

needless to say, the `config.nix` is already a valid module, since it has no options declaration, even evaluated by various `evalModules` call from `callPackageModule', the existed way it was used doesn't changed, nothing should break.

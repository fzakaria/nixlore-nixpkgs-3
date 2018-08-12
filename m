From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make it possible to override VSCode version
Date: Sun, 12 Aug 2018 12:08:09 +0000
Message-ID: <44897.c412338512@nixpkgs.nixlore.dev>
In-Reply-To: <44897@nixpkgs.nixlore.dev>
References: <44897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44897#issuecomment-412338512
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, let me expand on this a bit! It's true that it is possible to override everything, including the source code, using `overrideAttrs`. However, this is not a convenient for particular use case of "I want to install a specific version of this package using nix-shell". It's not convenient, b/c you'll need to figure out not only the version and hash of the package (which are usually published by vendors in some easily human-readable form), but the download url as well, and that might be tricky: usually its a template string, constructed from version, platform and other bits, and reconstructing it by hand is not really fun and requires peeking into the derivation source. Moreover, version in particular also often ends up in various attrs, most notably `name`, and hunting that down also requires some work.

What I am getting at is that it would be really convenient, for one off overrides, to be able to say `pkgs.myApp.override { version = "0.92.1"; sha256 ="..."; }`, without really picking into derivation's internals. However I see now that, presumably, none of the packages make version/hash overridable, so looks like this is a more general question than just changing this single pattern. I'll rise the more general discussion in the forum.

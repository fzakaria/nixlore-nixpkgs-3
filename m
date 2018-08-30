From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] firefox-esr-52: remove, it's EOL around now
Date: Thu, 30 Aug 2018 15:18:23 +0000
Message-ID: <45787.c417357744@nixpkgs.nixlore.dev>
In-Reply-To: <45787@nixpkgs.nixlore.dev>
References: <45787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45787#issuecomment-417357744
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Top-level `torbrowser` is `tor-browser-bundle-bin`, i.e. `patchelf`ed binary made by torproject (that attr needs to be moved to aliases to prevent confusion).

`firefoxPackages.tor-browser` is source-based build of the thing with the unbundling reverts maintained by SLNOS and with profile-dir-from-env patch of Nixpkgs, `tor-browser-bundle` top-level derivation then uses `firefoxPackages.tor-browser` to make a from-source built `tor-browser-bundle-bin` equivalent.

`firefoxPackages.tor-browser` is 52 based.

Building with OfBorg will fail either way, so I won't try to prove it that way, but looking at the changes I'm pretty sure `firefoxPackages.tor-browser` will be broken with this.

I'm also generally :-1: on dropping things to soon, older versions are sometimes useful for comparisons, and maintaining this one is not particularly expensive, it's only three optionals. I'm building those regularly, so I'll fix it the next time somebody breaks it again.

I'm :+1: on marking it insecure, though.

From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix on gentoo: uim and gtk+
Date: Fri, 08 Dec 2017 22:55:53 +0000
Message-ID: <32491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32491
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if it's the wrong place to ask this question, but I'm kinda stuck here.

So, I'm using `nix` on Gentoo Linux to manage part of my environment, and I'm running into a problem regarding UIM.

So, gtk+ installed by nix isn't aware of neither uim installed via portage globally, nor uim installed into nix profile. I would believe it boils down to `immodules`/`immodules.cache` not being updated (either properly or at all).

All the usual suspects, like
```
GTK_IM_MODULE=uim
XMODIFIERS=@im=uim
```
are in place.

I tried hacking my way around that, but had no luck at all. I mean, I can add path to `im-uim.so` into `immodules.cache` by hand, but I'd have to do that manually on every other update, which I obviously want to avoid. Automating that somehow proved to be too hard for me.

Any advice is appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32491

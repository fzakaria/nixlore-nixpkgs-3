From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Fri, 28 Apr 2017 22:06:49 +0000
Message-ID: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is turned off by default but I think we should fix all packages to respect it and then turn it on by default. To turn it on, just put `checkMeta = true;` into your nixpkgs config.

cc @shlevy @dezgeg @edolstra

###### Motivation for this change

I got sick of constantly seeing typos and accidental type errors in our meta tags, and people never notice them until Hydra complains. I'd probably eventually start adding a few more checks (like that `platforms` members are in an enum and so on) but this should get us 95% of the value.

It's turned off by default because there are tons of violations, which I'd propose fixing incrementally in separate commits. The very first failure is in binutils, which has a `priority` field as a string 😄 

###### Things done

Nothing. I just tried evaluating `stdenv` and got some failures, so there's work to be done 😁

N.B: this is _not_ a mass rebuild, and only affects evaluation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25304
base-commit: ce6eb0cbbe5398329a490b54dc2d259d9d48007b

From: "scealiontach" <scealiontach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools always copies closure content to root of image
Date: Thu, 16 Mar 2017 22:05:43 +0000
Message-ID: <23966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23966
X-GitHub-Login: scealiontach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, dockerTools ends up copying the contents of the derivations to the root of the docker container.  While broadly I agree this is a good thing, it isn't always appropriate.  For example using the wordpress package.  You end up with a pile of php and other stuff in the root of the container. That might lead one to think the next thing to do would be to point the document root of some server to the root of the container - which would be a bad thing, since you have, proc, dev, sys etc from there down.  Seems to me that we should be able to at minimum specify derivations which we do not want copied to the root, leaving just the closure under /nix/store.  Even better might be to be able to specify destination to copy derivation to other than root for some subset of derivations.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23966

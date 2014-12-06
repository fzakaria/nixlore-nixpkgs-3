From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Useless error message in nix-build
Date: Sat, 06 Dec 2014 11:38:51 +0000
Message-ID: <5240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5240
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following message while trying to run a test: 
`in the Nix store is forbidden (are you running nix-build inside the store?)`

To actually understand why this was a problem I had to read http://lists.science.uu.nl/pipermail/nix-dev/2007-June/000265.html . 

Additionally, I was running nix-build inside the store, but it's rather silly for any system to ask the user about anything itself can also know in a few microseconds. 

The correct solution is to either allow the behaviour in the first place, but write the output to some /tmp directory if there is more than enough space there, or alternatively, suggest that a user should first get nixpkgs checked out somewhere else before trying to do anything with nix-build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5240

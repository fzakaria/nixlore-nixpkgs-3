From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS containers don't get built
Date: Mon, 07 Dec 2015 14:33:51 +0000
Message-ID: <11523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11523
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since one or two weeks newly created nixos containers won't be built at all (on `master` branch). Independent on the method of creation (declarative, imperative, nixops) their root under `/var/lib/containers` will contain nothing except `/etc/nixos/configuration.nix`.

Here is an example:
1. `nixos-container create test`
2. `nixos-container start test` fails will blaming `/var/lib/containers/test` does not contain a full filesystem
3. `/var/lib/containers/test` does only consist of `/etc/nixos/configuration.nix`

I can reproduce this behavior on three different machines running on current to up to 4 days old `master`. Due the massive amount of resulting recompilation I wasn't able to bisect the intriguing commit yet. Further I have just started using containers therefore my understanding of their internals isn't good enough to fastly find the bug. Maybe someone can lead me in the right direction or is able to reproduce this error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11523

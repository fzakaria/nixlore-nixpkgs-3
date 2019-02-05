From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: provide nss modules globally instead of hacking them with nscd
Date: Tue, 05 Feb 2019 16:26:16 +0000
Message-ID: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently proxy all nss requests through nscd so we can add nss modules (see https://github.com/NixOS/nixpkgs/pull/50316/commits/1d5f4cbb784904e0a6420cc62b0b24ca0873abc5)

This is bad, as glibc quickly falls back to resolving locally if resolution through nscd takes too long, and in that case without custom nss modules loaded.

Not relying solely on nscd, but rather assembling together an nss modules path, and writing that nix store path into `/etc/ld.so.conf` seems to be a better solution and should work.

Using the actual path instead of a symlink should also avoid most problems with binaries and ABI breakages of glibc as described in https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-460343238 that might occur when switching to a more recent glibc - at least it should be better than the half-broken state with nscd timing out that we currently might have.

cc @arianvp @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55276

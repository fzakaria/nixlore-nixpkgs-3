From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make nix package easier to override
Date: Thu, 27 Jun 2019 14:18:55 +0000
Message-ID: <63857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63857
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently you (apparently) can't easily override `nix` with your own patched version by overriding `src` to your git fork.

That is because that needs setting `fromGit = true` as an argument to the `common` function in https://github.com/NixOS/nixpkgs/blob/5f78fa399da1cbca3591930d58e2c2a68c8c8a44/pkgs/tools/package-management/nix/default.nix#L11

and you can't get at that because `common` is in a `let` block and not exported.

---

Would anyone mind if that was rewritten, so that we can use normal `.override`s for things like `fromGit`?

Also, please let me know if this is already possible and I just haven't figured out how.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63857

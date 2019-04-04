From: "DanBurton" <DanBurton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package sets should use mirrors when hackage is down
Date: Thu, 04 Apr 2019 16:15:22 +0000
Message-ID: <58971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58971
X-GitHub-Login: DanBurton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

During Hackage downtime, nix builds are needlessly broken. There are mirrors available; we should use them.

https://github.com/NixOS/nixpkgs/blob/b306b4cf1a9709dd8e671af6ebf75151e359e54f/pkgs/development/haskell-modules/make-package-set.nix#L186

See: https://www.reddit.com/r/haskell/comments/b99cef/hackage_downtime/

Mirrors include:
* http://objects-us-east-1.dream.io/hackage-mirror/
* http://hackage.fpcomplete.com/


### Steps to reproduce

I'm a third party reporting errors I've heard of, so I don't have precise repro steps.
Do certain Haskell-related build stuff during Hackage downtime, I guess?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58971

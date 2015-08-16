From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell packages not matching broken version should be allowed.
Date: Sun, 16 Aug 2015 22:47:55 +0000
Message-ID: <9287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9287
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written, if a Haskell package does not match the broken version, the assert fails which aborts the evaluation.  I observed this with cmdlib, which is marked as broken for "0.3.5", but the new version in hackage-packages.nix is "0.3.6".  I believe that the attached captures the intent: broken packages versions are marked as broken and non-broken versions are accepted as-is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9287
base-commit: 1d35d31a2fe2c48918fd42f65a21fe0464b93a3e

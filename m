From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haddock-api: fix build on GHC-8.0.2
Date: Thu, 02 Feb 2017 12:55:31 +0000
Message-ID: <22369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22369
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I discovered that `ghcjsHEAD` doesn't build ([my bad](https://github.com/NixOS/nixpkgs/commit/bd613c20f42e62dea8681724f6217bb2915e3bdc)) because its dependency `haddock-api` doesn't build on GHC-8.0.2. This patch should fix that.

There's another [problem](https://github.com/yesodweb/Shelly.hs/issues/130) with the `shelly` library which I'm investigating right now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22369
base-commit: c69d1dbab61118f65c2a21cb70dc62f78121a8bd

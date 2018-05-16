From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] top-level: build winePackages on Hydra
Date: Wed, 16 May 2018 23:07:53 +0000
Message-ID: <40620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40620
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use case: I would like to work around https://bugs.winehq.org/show_bug.cgi?id=41930, and that requires Wine build with `openglSupport = false;`. That currently means I have to build Wine. It would be neat to be able to use `winePackages.minimal` from cache.

The same concern largely applies to `wineUnstable`, which is the latest development release of Wine without experimental staging patches on top of it. Staging breaks many apps (which is why those patches aren't merged upstream), but some crucial fix might have been merged recently and is not in stable yet. (This, for example, applies to The Sims 4).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40620
base-commit: e3b3eac630b686dac89895eab6a4d9245362d5f4

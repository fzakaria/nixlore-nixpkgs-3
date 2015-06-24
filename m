From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tiled: update to 0.12.3 and build with qt5
Date: Wed, 24 Jun 2015 10:18:16 +0000
Message-ID: <8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8481
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @ttuegel 
the setup-hook of qtbase add a lot of unwanted depends to tiled by
writting `propagated-build-inputs` and `propagated-user-env-packages`.
when using `qt5.tools`, it will add qtwebkit, qtsvg, etc.

does the propagation really needed?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8481
base-commit: 4ad434e521fb27ecf9f3667a43307ee7a4346115

From: "mdesmedt" <mdesmedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Wed, 16 Dec 2026 04:53:06 +0000
Message-ID: <601889.c7759692980@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#issuecomment-7759692980
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a small issue with using this PR an an overlay. The patch `fix-quick-controls-style-module-name.patch` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qtutilities/default.nix fails the hash check. I'm pointing it locally to `https://github.com/Martchus/qtutilities/commit/5984e874b45c26d24f801690227b78d9ff67bfea.diff` instead to match the hash `sha256-w4fD73eiDZMy2iZtDykAAdI0GT4/9PptCxbiQPX5ZP4=` though I'm not entirely sure whether the url or the hash should change.

My local workaround:
```
patches = [
  (prev.fetchpatch {
    name = "fix-quick-controls-style-module-name.patch";
    url = "https://github.com/Martchus/qtutilities/commit/5984e874b45c26d24f801690227b78d9ff67bfea.diff";
    hash = "sha256-w4fD73eiDZMy2iZtDykAAdI0GT4/9PptCxbiQPX5ZP4=";
  })
];
```

From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Separate truely top-level code from indices used per bootstrapping stage
Date: Fri, 16 Dec 2016 15:44:50 +0000
Message-ID: <21209.patch.915ab72d316f@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209/commits/915ab72d316fccb1f1a8c6d45f3b00d70a185bc5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Truely top level stays in `pkgs/top-level`
 - Indices go in `pkgs/indices`
---
 pkgs/indices/aliases.nix                   |   135 +
 pkgs/indices/all-packages.nix              | 17754 ++++++
 pkgs/indices/default.nix                   |   108 +
 pkgs/indices/dotnet-packages.nix           |   871 +
 pkgs/indices/emacs-packages.nix            |   347 +
 pkgs/indices/emscripten-packages.nix       |   103 +
 pkgs/indices/haskell-packages.nix          |   281 +
 pkgs/indices/lua-packages.nix              |   457 +
 pkgs/indices/node-packages-generated.nix   | 53358 +++++++++++++++++++
 pkgs/indices/node-packages.json            |   192 +
 pkgs/indices/node-packages.nix             |   102 +
 pkgs/indices/ocaml-packages.nix            |   719 +
 pkgs/indices/perl-packages.nix             | 14825 ++++++
 pkgs/indices/php-packages.nix              |   289 +
 pkgs/indices/pure-packages.nix             |    33 +
 pkgs/indices/python-packages.nix           | 31512 +++++++++++
 pkgs/indices/rust-packages.nix             |    50 +
 pkgs/top-level/aliases.nix                 |   135 -
 pkgs/top-level/all-packages.nix            | 17754 ------
 pkgs/top-level/default.nix                 |     2 +-
 pkgs/top-level/dotnet-packages.nix         |   871 -
 pkgs/top-level/emacs-packages.nix          |   347 -
 pkgs/top-level/emscripten-packages.nix     |   103 -
 pkgs/top-level/haskell-packages.nix        |   281 -
 pkgs/top-level/lua-packages.nix            |   457 -
 pkgs/top-level/node-packages-generated.nix | 53358 -------------------
 pkgs/top-level/node-packages.json          |   192 -
 pkgs/top-level/node-packages.nix           |   102 -
 pkgs/top-level/ocaml-packages.nix          |   719 -
 pkgs/top-level/perl-packages.nix           | 14825 ------
 pkgs/top-level/php-packages.nix            |   289 -
 pkgs/top-level/pure-packages.nix           |    33 -
 pkgs/top-level/python-packages.nix         | 31512 -----------
 pkgs/top-level/rust-packages.nix           |    50 -
 pkgs/top-level/stage.nix                   |   108 -
 35 files changed, 121137 insertions(+), 121137 deletions(-)
 create mode 100644 pkgs/indices/aliases.nix
 create mode 100644 pkgs/indices/all-packages.nix
 create mode 100644 pkgs/indices/default.nix
 create mode 100644 pkgs/indices/dotnet-packages.nix
 create mode 100644 pkgs/indices/emacs-packages.nix
 create mode 100644 pkgs/indices/emscripten-packages.nix
 create mode 100644 pkgs/indices/haskell-packages.nix
 create mode 100644 pkgs/indices/lua-packages.nix
 create mode 100644 pkgs/indices/node-packages-generated.nix
 create mode 100644 pkgs/indices/node-packages.json
 create mode 100644 pkgs/indices/node-packages.nix
 create mode 100644 pkgs/indices/ocaml-packages.nix
 create mode 100644 pkgs/indices/perl-packages.nix
 create mode 100644 pkgs/indices/php-packages.nix
 create mode 100644 pkgs/indices/pure-packages.nix
 create mode 100644 pkgs/indices/python-packages.nix
 create mode 100644 pkgs/indices/rust-packages.nix
 delete mode 100644 pkgs/top-level/aliases.nix
 delete mode 100644 pkgs/top-level/all-packages.nix
 delete mode 100644 pkgs/top-level/dotnet-packages.nix
 delete mode 100644 pkgs/top-level/emacs-packages.nix
 delete mode 100644 pkgs/top-level/emscripten-packages.nix
 delete mode 100644 pkgs/top-level/haskell-packages.nix
 delete mode 100644 pkgs/top-level/lua-packages.nix
 delete mode 100644 pkgs/top-level/node-packages-generated.nix
 delete mode 100644 pkgs/top-level/node-packages.json
 delete mode 100644 pkgs/top-level/node-packages.nix
 delete mode 100644 pkgs/top-level/ocaml-packages.nix
 delete mode 100644 pkgs/top-level/perl-packages.nix
 delete mode 100644 pkgs/top-level/php-packages.nix
 delete mode 100644 pkgs/top-level/pure-packages.nix
 delete mode 100644 pkgs/top-level/python-packages.nix
 delete mode 100644 pkgs/top-level/rust-packages.nix
 delete mode 100644 pkgs/top-level/stage.nix

[nixlore: this patch is 7851008 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/indices/aliases.nix b/pkgs/indices/aliases.nix
diff --git a/pkgs/indices/all-packages.nix b/pkgs/indices/all-packages.nix
diff --git a/pkgs/indices/default.nix b/pkgs/indices/default.nix
diff --git a/pkgs/indices/dotnet-packages.nix b/pkgs/indices/dotnet-packages.nix
diff --git a/pkgs/indices/emacs-packages.nix b/pkgs/indices/emacs-packages.nix
diff --git a/pkgs/indices/emscripten-packages.nix b/pkgs/indices/emscripten-packages.nix
diff --git a/pkgs/indices/haskell-packages.nix b/pkgs/indices/haskell-packages.nix
diff --git a/pkgs/indices/lua-packages.nix b/pkgs/indices/lua-packages.nix
diff --git a/pkgs/indices/node-packages-generated.nix b/pkgs/indices/node-packages-generated.nix
diff --git a/pkgs/indices/node-packages.json b/pkgs/indices/node-packages.json
diff --git a/pkgs/indices/node-packages.nix b/pkgs/indices/node-packages.nix
diff --git a/pkgs/indices/ocaml-packages.nix b/pkgs/indices/ocaml-packages.nix
diff --git a/pkgs/indices/perl-packages.nix b/pkgs/indices/perl-packages.nix
diff --git a/pkgs/indices/php-packages.nix b/pkgs/indices/php-packages.nix
diff --git a/pkgs/indices/pure-packages.nix b/pkgs/indices/pure-packages.nix
diff --git a/pkgs/indices/python-packages.nix b/pkgs/indices/python-packages.nix
diff --git a/pkgs/indices/rust-packages.nix b/pkgs/indices/rust-packages.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
diff --git a/pkgs/top-level/pure-packages.nix b/pkgs/top-level/pure-packages.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/915ab72d316fccb1f1a8c6d45f3b00d70a185bc5.patch

From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] beamPackages: Add support for Mix and Erlang.mk
Date: Wed, 20 Apr 2016 21:11:16 +0000
Message-ID: <14858.patch.8dbcb4e35ecc@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/8dbcb4e35ecc2513dab1ed8cb6052f68ab0a6537
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/build-erlang-mk.nix          |    86 +
 pkgs/development/beam-modules/build-hex.nix   |    19 +
 pkgs/development/beam-modules/build-mix.nix   |    86 +
 .../development/beam-modules/build-rebar3.nix |    89 +
 pkgs/development/beam-modules/default.nix     |    17 +
 pkgs/development/beam-modules/fetch-hex.nix   |    34 +
 .../development/beam-modules/hex-packages.nix | 43524 ++++++++++++++++
 .../beam-modules/hex-registry-snapshot.nix    |    23 +
 pkgs/development/beam-modules/hex/default.nix |    58 +
 pkgs/development/beam-modules/mix-bootstrap   |   112 +
 .../beam-modules/pgsql/default.nix            |    34 +
 .../beam-modules/webdriver/default.nix        |    40 +
 pkgs/development/erlang-modules/build-hex.nix |    19 -
 .../erlang-modules/build-rebar3.nix           |    88 -
 pkgs/development/erlang-modules/default.nix   |    14 -
 .../erlang-modules/hex-packages.nix           |  3027 --
 .../erlang-modules/webdriver/default.nix      |    40 -
 .../tools/build-managers/rebar3/default.nix   |     7 +-
 .../tools/build-managers/rebar3/fetch-hex.nix |    34 -
 pkgs/top-level/all-packages.nix               |     9 +-
 20 files changed, 44130 insertions(+), 3230 deletions(-)
 create mode 100644 pkgs/development/beam-modules/build-erlang-mk.nix
 create mode 100644 pkgs/development/beam-modules/build-hex.nix
 create mode 100644 pkgs/development/beam-modules/build-mix.nix
 create mode 100644 pkgs/development/beam-modules/build-rebar3.nix
 create mode 100644 pkgs/development/beam-modules/default.nix
 create mode 100644 pkgs/development/beam-modules/fetch-hex.nix
 create mode 100644 pkgs/development/beam-modules/hex-packages.nix
 create mode 100644 pkgs/development/beam-modules/hex-registry-snapshot.nix
 create mode 100644 pkgs/development/beam-modules/hex/default.nix
 create mode 100755 pkgs/development/beam-modules/mix-bootstrap
 create mode 100644 pkgs/development/beam-modules/pgsql/default.nix
 create mode 100644 pkgs/development/beam-modules/webdriver/default.nix
 delete mode 100644 pkgs/development/erlang-modules/build-hex.nix
 delete mode 100644 pkgs/development/erlang-modules/build-rebar3.nix
 delete mode 100644 pkgs/development/erlang-modules/default.nix
 delete mode 100644 pkgs/development/erlang-modules/hex-packages.nix
 delete mode 100644 pkgs/development/erlang-modules/webdriver/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/rebar3/fetch-hex.nix

[nixlore: this patch is 1485612 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
diff --git a/pkgs/development/beam-modules/build-hex.nix b/pkgs/development/beam-modules/build-hex.nix
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
diff --git a/pkgs/development/beam-modules/fetch-hex.nix b/pkgs/development/beam-modules/fetch-hex.nix
diff --git a/pkgs/development/beam-modules/hex-packages.nix b/pkgs/development/beam-modules/hex-packages.nix
diff --git a/pkgs/development/beam-modules/hex-registry-snapshot.nix b/pkgs/development/beam-modules/hex-registry-snapshot.nix
diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
diff --git a/pkgs/development/beam-modules/pgsql/default.nix b/pkgs/development/beam-modules/pgsql/default.nix
diff --git a/pkgs/development/beam-modules/webdriver/default.nix b/pkgs/development/beam-modules/webdriver/default.nix
diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
diff --git a/pkgs/development/erlang-modules/build-rebar3.nix b/pkgs/development/erlang-modules/build-rebar3.nix
diff --git a/pkgs/development/erlang-modules/default.nix b/pkgs/development/erlang-modules/default.nix
diff --git a/pkgs/development/erlang-modules/hex-packages.nix b/pkgs/development/erlang-modules/hex-packages.nix
diff --git a/pkgs/development/erlang-modules/webdriver/default.nix b/pkgs/development/erlang-modules/webdriver/default.nix
diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
diff --git a/pkgs/development/tools/build-managers/rebar3/fetch-hex.nix b/pkgs/development/tools/build-managers/rebar3/fetch-hex.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8dbcb4e35ecc2513dab1ed8cb6052f68ab0a6537.patch

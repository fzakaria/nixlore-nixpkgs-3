From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] texlive: 2018 -> 2019
Date: Sun, 20 Oct 2019 02:48:41 +0000
Message-ID: <71419.patch.97dbf112b459@nixpkgs.nixlore.dev>
In-Reply-To: <71419@nixpkgs.nixlore.dev>
References: <71419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71419/commits/97dbf112b45928ddeff205f0fadb64f9210bf7c6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

biber: 2.12 -> 2.13

Vendored potrace was moved from libs/potrace to
texk/dvisvgm/dvisvgm-src/libs/potrace. Unfortunately, it is not trivial
to remove it from there, so for now dvisvgm seems to be using its
vendored dependencies.
---
 pkgs/tools/typesetting/biber/default.nix      |    17 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |    76 +-
 .../tools/typesetting/tex/texlive/default.nix |    10 +-
 .../typesetting/tex/texlive/fixedHashes.nix   |  5323 ++---
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 18539 ++++++++--------
 5 files changed, 12491 insertions(+), 11474 deletions(-)

[nixlore: this patch is 3387596 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/97dbf112b45928ddeff205f0fadb64f9210bf7c6.patch

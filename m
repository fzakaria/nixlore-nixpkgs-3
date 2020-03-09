From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] texlive: 2019 -> 2019-final
Date: Mon, 09 Mar 2020 23:29:14 +0000
Message-ID: <82199.patch.9752593eb093@nixpkgs.nixlore.dev>
In-Reply-To: <82199@nixpkgs.nixlore.dev>
References: <82199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82199/commits/9752593eb093313d428249fb58480d07c5c3f6db
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biber package is now at 2.14, but TextBibTeX is still required.

Few changes were needed for newly introduced scripts-extra path. This
broke some of our old tricks which were relying on having writable
script directories. The changes to the script locations made buildEnv
create symlinks to the script directories instead of directories of
symlinks to scripts. The changes to texlinks.sh and texlive/TeXLive
perl path were made because of this.
---
 pkgs/tools/typesetting/biber/default.nix      |    3 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   21 +
 .../tools/typesetting/tex/texlive/combine.nix |   22 +-
 .../tools/typesetting/tex/texlive/default.nix |   13 +-
 .../typesetting/tex/texlive/fixedHashes.nix   | 2161 +++++----
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 3882 +++++++++++------
 6 files changed, 3753 insertions(+), 2349 deletions(-)

[nixlore: this patch is 752778 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9752593eb093313d428249fb58480d07c5c3f6db.patch

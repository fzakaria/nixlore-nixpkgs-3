From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] texlive: 2019 -> 2019-final
Date: Sat, 28 Mar 2020 01:13:54 +0000
Message-ID: <83556.patch.08aec1877ef2@nixpkgs.nixlore.dev>
In-Reply-To: <83556@nixpkgs.nixlore.dev>
References: <83556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83556/commits/08aec1877ef219ed7cd0e353485cefe8ea70fd3a
X-GitHub-Login: bhipple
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

(cherry picked from commit 9752593eb093313d428249fb58480d07c5c3f6db)
---
 pkgs/tools/typesetting/biber/default.nix      |    3 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   21 +
 .../tools/typesetting/tex/texlive/combine.nix |   22 +-
 .../tools/typesetting/tex/texlive/default.nix |   13 +-
 .../typesetting/tex/texlive/fixedHashes.nix   | 2161 +++++----
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 3882 +++++++++++------
 6 files changed, 3753 insertions(+), 2349 deletions(-)

[nixlore: this patch is 752848 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/08aec1877ef219ed7cd0e353485cefe8ea70fd3a.patch

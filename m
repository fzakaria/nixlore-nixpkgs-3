From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/83] buildPerlPackage: name -> (pname, version)
Date: Wed, 03 Jul 2019 07:01:47 +0000
Message-ID: <64236.patch.b3cc65f8b9b1@nixpkgs.nixlore.dev>
In-Reply-To: <64236@nixpkgs.nixlore.dev>
References: <64236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64236/commits/b3cc65f8b9b1c0e40c76af4293f6a1aa30cde96a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/gscan2pdf/default.nix            |    4 +-
 .../applications/misc/get_iplayer/default.nix |    2 +-
 .../perl-modules/BerkeleyDB/default.nix       |    7 +-
 .../Compress-Raw-Zlib/default.nix             |    7 +-
 .../perl-modules/DBD-Oracle/default.nix       |    7 +-
 .../perl-modules/DBD-Pg/default.nix           |    7 +-
 .../perl-modules/DBD-SQLite/default.nix       |    5 +-
 .../perl-modules/DBD-mysql/default.nix        |    5 +-
 .../perl-modules/DBD-sybase/default.nix       |    7 +-
 .../perl-modules/DB_File/default.nix          |    7 +-
 pkgs/development/perl-modules/MNI/default.nix |    5 +-
 .../perl-modules/generic/default.nix          |   14 +-
 .../perl-modules/maatkit/default.nix          |    7 +-
 .../tools/analysis/egypt/default.nix          |    4 +-
 pkgs/development/tools/misc/ninka/default.nix |    2 +-
 pkgs/development/web/wml/default.nix          |    5 +-
 pkgs/servers/foswiki/default.nix              |    4 +-
 pkgs/servers/mail/postfix/pflogsumm.nix       |    4 +-
 pkgs/servers/mail/spamassassin/default.nix    |    5 +-
 .../monitoring/fusion-inventory/default.nix   |    2 +-
 pkgs/servers/openxpki/default.nix             |    3 +-
 pkgs/servers/slimserver/default.nix           |    2 +-
 pkgs/tools/backup/znapzend/default.nix        |   10 +-
 .../tools/filesystems/file-rename/default.nix |    7 +-
 pkgs/tools/graphics/feedgnuplot/default.nix   |    2 +-
 pkgs/tools/graphics/graph-easy/default.nix    |    6 +-
 pkgs/tools/misc/rename/default.nix            |    2 +-
 pkgs/tools/misc/shelldap/default.nix          |    2 +-
 pkgs/tools/networking/ddclient/default.nix    |    4 +-
 pkgs/tools/system/awstats/default.nix         |    4 +-
 pkgs/tools/typesetting/biber/default.nix      |    4 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |    3 +-
 .../virtualization/linode-cli/default.nix     |    2 +-
 pkgs/top-level/perl-packages.nix              | 7365 ++++++++++-------
 34 files changed, 4470 insertions(+), 3056 deletions(-)

[nixlore: this patch is 639446 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
diff --git a/pkgs/applications/misc/get_iplayer/default.nix b/pkgs/applications/misc/get_iplayer/default.nix
diff --git a/pkgs/development/perl-modules/BerkeleyDB/default.nix b/pkgs/development/perl-modules/BerkeleyDB/default.nix
diff --git a/pkgs/development/perl-modules/Compress-Raw-Zlib/default.nix b/pkgs/development/perl-modules/Compress-Raw-Zlib/default.nix
diff --git a/pkgs/development/perl-modules/DBD-Oracle/default.nix b/pkgs/development/perl-modules/DBD-Oracle/default.nix
diff --git a/pkgs/development/perl-modules/DBD-Pg/default.nix b/pkgs/development/perl-modules/DBD-Pg/default.nix
diff --git a/pkgs/development/perl-modules/DBD-SQLite/default.nix b/pkgs/development/perl-modules/DBD-SQLite/default.nix
diff --git a/pkgs/development/perl-modules/DBD-mysql/default.nix b/pkgs/development/perl-modules/DBD-mysql/default.nix
diff --git a/pkgs/development/perl-modules/DBD-sybase/default.nix b/pkgs/development/perl-modules/DBD-sybase/default.nix
diff --git a/pkgs/development/perl-modules/DB_File/default.nix b/pkgs/development/perl-modules/DB_File/default.nix
diff --git a/pkgs/development/perl-modules/MNI/default.nix b/pkgs/development/perl-modules/MNI/default.nix
diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
diff --git a/pkgs/development/perl-modules/maatkit/default.nix b/pkgs/development/perl-modules/maatkit/default.nix
diff --git a/pkgs/development/tools/analysis/egypt/default.nix b/pkgs/development/tools/analysis/egypt/default.nix
diff --git a/pkgs/development/tools/misc/ninka/default.nix b/pkgs/development/tools/misc/ninka/default.nix
diff --git a/pkgs/development/web/wml/default.nix b/pkgs/development/web/wml/default.nix
diff --git a/pkgs/servers/foswiki/default.nix b/pkgs/servers/foswiki/default.nix
diff --git a/pkgs/servers/mail/postfix/pflogsumm.nix b/pkgs/servers/mail/postfix/pflogsumm.nix
diff --git a/pkgs/servers/mail/spamassassin/default.nix b/pkgs/servers/mail/spamassassin/default.nix
diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
diff --git a/pkgs/servers/openxpki/default.nix b/pkgs/servers/openxpki/default.nix
diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
diff --git a/pkgs/tools/filesystems/file-rename/default.nix b/pkgs/tools/filesystems/file-rename/default.nix
diff --git a/pkgs/tools/graphics/feedgnuplot/default.nix b/pkgs/tools/graphics/feedgnuplot/default.nix
diff --git a/pkgs/tools/graphics/graph-easy/default.nix b/pkgs/tools/graphics/graph-easy/default.nix
diff --git a/pkgs/tools/misc/rename/default.nix b/pkgs/tools/misc/rename/default.nix
diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
diff --git a/pkgs/tools/system/awstats/default.nix b/pkgs/tools/system/awstats/default.nix
diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b3cc65f8b9b1c0e40c76af4293f6a1aa30cde96a.patch

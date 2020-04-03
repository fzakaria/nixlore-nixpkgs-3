From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] peertube: Update copy of immae's code
Date: Fri, 03 Apr 2020 13:52:36 +0000
Message-ID: <84189.patch.861da90feac8@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/861da90feac84dcee733ca93ee86a84666bfd121
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../servers/peertube/client-yarn-packages.nix | 13640 ++++++++++++++++
 pkgs/servers/peertube/default.nix             |   370 +-
 pkgs/servers/peertube/ldap.patch              |   507 +-
 pkgs/servers/peertube/ldap_yarn.patch         |   278 -
 pkgs/servers/peertube/peertube.json           |     8 +-
 pkgs/servers/peertube/sendmail.patch          |    24 +-
 .../servers/peertube/server-yarn-packages.nix |  8735 ++++++++++
 pkgs/servers/peertube/yarn-packages.nix       | 11552 -------------
 pkgs/servers/peertube/yarn_fix_bluebird.patch |    53 -
 .../peertube/yarn_fix_bluebird_ldap.patch     |    53 -
 .../servers/peertube/yarn_fix_http_node.patch |    26 +
 11 files changed, 22895 insertions(+), 12351 deletions(-)
 create mode 100644 pkgs/servers/peertube/client-yarn-packages.nix
 delete mode 100644 pkgs/servers/peertube/ldap_yarn.patch
 create mode 100644 pkgs/servers/peertube/server-yarn-packages.nix
 delete mode 100644 pkgs/servers/peertube/yarn-packages.nix
 delete mode 100644 pkgs/servers/peertube/yarn_fix_bluebird.patch
 delete mode 100644 pkgs/servers/peertube/yarn_fix_bluebird_ldap.patch
 create mode 100644 pkgs/servers/peertube/yarn_fix_http_node.patch

[nixlore: this patch is 1216273 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/peertube/client-yarn-packages.nix b/pkgs/servers/peertube/client-yarn-packages.nix
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
diff --git a/pkgs/servers/peertube/ldap.patch b/pkgs/servers/peertube/ldap.patch
diff --git a/pkgs/servers/peertube/ldap_yarn.patch b/pkgs/servers/peertube/ldap_yarn.patch
diff --git a/pkgs/servers/peertube/peertube.json b/pkgs/servers/peertube/peertube.json
diff --git a/pkgs/servers/peertube/sendmail.patch b/pkgs/servers/peertube/sendmail.patch
diff --git a/pkgs/servers/peertube/server-yarn-packages.nix b/pkgs/servers/peertube/server-yarn-packages.nix
diff --git a/pkgs/servers/peertube/yarn-packages.nix b/pkgs/servers/peertube/yarn-packages.nix
diff --git a/pkgs/servers/peertube/yarn_fix_bluebird.patch b/pkgs/servers/peertube/yarn_fix_bluebird.patch
diff --git a/pkgs/servers/peertube/yarn_fix_bluebird_ldap.patch b/pkgs/servers/peertube/yarn_fix_bluebird_ldap.patch
diff --git a/pkgs/servers/peertube/yarn_fix_http_node.patch b/pkgs/servers/peertube/yarn_fix_http_node.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/861da90feac84dcee733ca93ee86a84666bfd121.patch

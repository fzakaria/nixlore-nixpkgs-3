From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: Apply a IndexDB Patch
Date: Mon, 06 Jan 2020 19:52:35 +0000
Message-ID: <77126.patch.01c982219e75@nixpkgs.nixlore.dev>
In-Reply-To: <77126@nixpkgs.nixlore.dev>
References: <77126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77126/commits/01c982219e75949b1ed7786b6cf032a45ff168cf
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves https://bugzilla.mozilla.org/show_bug.cgi?id=1601707
and https://github.com/vector-im/riot-web/issues/11711
---
 pkgs/applications/networking/browsers/firefox/common.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 66d499e779e7..18315a9c3e94 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -110,7 +110,12 @@ let
       url = "https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/09c7fa0dc1d87922e3b464c0fa084df1227fca79/extra/firefox/build-arm-libopus.patch";
       sha256 = "1zg56v3lc346fkzcjjx21vjip2s9hb2xw4pvza1dsfdnhsnzppfp";
     })
-  ] ++ lib.optional (lib.versionAtLeast ffversion "71") ./fix-ff71-lto.patch
+  ]
+  ++ lib.optional (lib.versionAtLeast ffversion "71") (fetchpatch {
+      name = "fix-temporary-lifetimes-in-lifetimes.patch";
+      url = "https://phabricator.services.mozilla.com/D56876?download=true";
+      sha256 = "02pb035w26rfbidl81z96gp9i23b3nrmds97li4fwi4s5abqwhlx";
+    })
   ++ patches;
 
 in

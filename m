From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celt: Added version 0.11.1
Date: Sun, 12 Mar 2017 00:53:19 +0000
Message-ID: <23774.patch.f10ae480a3a0@nixpkgs.nixlore.dev>
In-Reply-To: <23774@nixpkgs.nixlore.dev>
References: <23774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23774/commits/f10ae480a3a0662404191b7b7874ed8b2d7206e2
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/celt/0.11.1.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/development/libraries/celt/0.11.1.nix

diff --git a/pkgs/development/libraries/celt/0.11.1.nix b/pkgs/development/libraries/celt/0.11.1.nix
new file mode 100644
index 000000000000..c7e6888ecd32
--- /dev/null
+++ b/pkgs/development/libraries/celt/0.11.1.nix
@@ -0,0 +1,10 @@
+{ callPackage, fetchurl, ... } @ args:
+
+callPackage ./generic.nix (args // rec{
+  version = "0.11.1";
+
+  src = fetchurl {
+    url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+    sha256 = "1gsc3pxydyzzra8w0r6hrrsalm76lrq4lw6bd283qa4bpagmghh1";
+  };
+})

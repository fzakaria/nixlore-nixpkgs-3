From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] Ugly hack until we can update openjdk. Without this openjdk fails with: Error: time is more than 10 years from present: 1104530400000
Date: Mon, 02 Mar 2015 08:18:00 +0000
Message-ID: <6626.patch.3279579bc4f7@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/3279579bc4f7fcee4061585a33e637a828c833b8
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also:
   http://permalink.gmane.org/gmane.os.netbsd.devel.pkgsrc.user/20888
---
 pkgs/development/compilers/openjdk/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
index 6a07c7af69e2..72ad0d1263c3 100644
--- a/pkgs/development/compilers/openjdk/default.nix
+++ b/pkgs/development/compilers/openjdk/default.nix
@@ -90,6 +90,12 @@ stdenv.mkDerivation rec {
        --replace XXX_PAXFLAGS_XXX ${paxflags}
     substituteInPlace jdk/make/common/Program.gmk  \
        --replace XXX_PAXFLAGS_XXX ${paxflags}
+
+    # Real ugly hack until we can update openjdk. Without this openjdk fails with:
+    #   Error: time is more than 10 years from present: 1104530400000
+    # See:
+    #   http://permalink.gmane.org/gmane.os.netbsd.devel.pkgsrc.user/20888
+    sed -i 's|TR=TRL;2004-12-31-22-00-00;TRY|TR=TRY|' ./jdk/src/share/classes/java/util/CurrencyData.properties
   '';
 
   installPhase = ''

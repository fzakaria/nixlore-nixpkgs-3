From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fetchfossil: Don't let Fossil write to $out/.fossil.
Date: Fri, 19 Aug 2016 06:12:36 +0000
Message-ID: <17837.patch.23a50ca40776@nixpkgs.nixlore.dev>
In-Reply-To: <17837@nixpkgs.nixlore.dev>
References: <17837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17837/commits/23a50ca40776464ea18dc1c7136a37d3e11c5840
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfossil/builder.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchfossil/builder.sh b/pkgs/build-support/fetchfossil/builder.sh
index a44296543bea..89bfeb89cfc0 100644
--- a/pkgs/build-support/fetchfossil/builder.sh
+++ b/pkgs/build-support/fetchfossil/builder.sh
@@ -3,7 +3,8 @@ header "Cloning Fossil $url into $out"
 
 # Fossil, bless its adorable little heart, wants to write global configuration
 # to $HOME/.fossil. AFAICT, there is no way to disable this functionality.
-export HOME=.
+# Instead, we'll let it write to the build directory.
+export HOME=$(pwd)
 
 # We must explicitly set the admin user for the clone to something reasonable.
 fossil clone -A nobody "$url" fossil-clone.fossil

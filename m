From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] update-luarocks-packages: reference only 1 server
Date: Sat, 07 Sep 2019 12:10:49 +0000
Message-ID: <68258.patch.89c3c1cb4284@nixpkgs.nixlore.dev>
In-Reply-To: <68258@nixpkgs.nixlore.dev>
References: <68258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68258/commits/89c3c1cb4284e4712b8509349620a0cd07c39bce
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now pass a configuration file when calling luarocks to prevent
impurities.
---
 maintainers/scripts/luarocks-config.lua      | 3 +++
 maintainers/scripts/update-luarocks-packages | 1 +
 2 files changed, 4 insertions(+)
 create mode 100644 maintainers/scripts/luarocks-config.lua

diff --git a/maintainers/scripts/luarocks-config.lua b/maintainers/scripts/luarocks-config.lua
new file mode 100644
index 000000000000..40b2d611c322
--- /dev/null
+++ b/maintainers/scripts/luarocks-config.lua
@@ -0,0 +1,3 @@
+rocks_servers = {
+	"https://luarocks.org"
+}
diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index a8d67d208e38..1a31d71086fa 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -15,6 +15,7 @@ CSV_FILE="maintainers/scripts/luarocks-packages.csv"
 TMP_FILE="$(mktemp)"
 # Set in the update-luarocks-shell.nix
 NIXPKGS_PATH="$LUAROCKS_NIXPKGS_PATH"
+export LUAROCKS_CONFIG="$NIXPKGS_PATH/maintainers/scripts/luarocks-config.lua"
 
 # 10 is a pretty arbitrary number of simultaneous jobs, but it is generally
 # impolite to hit a webserver with *too* many simultaneous connections :)

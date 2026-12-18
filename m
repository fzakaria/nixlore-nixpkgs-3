From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] binance: check for empty version in updateScript
Date: Fri, 18 Dec 2026 16:32:04 +0000
Message-ID: <604289.patch.8103258ee06a@nixpkgs.nixlore.dev>
In-Reply-To: <604289@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289/commits/8103258ee06a33d7a4d03db1b86a8390907278eb
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163204.DmS-0zeW3mLmW0LffaMbRmxyiwLs-VoK1YpNTpRHMrk@z>

---
 pkgs/by-name/bi/binance/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
index 34d443816407..dd209bfc65d2 100644
--- a/pkgs/by-name/bi/binance/package.nix
+++ b/pkgs/by-name/bi/binance/package.nix
@@ -79,6 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
     text = ''
       yml=$(curl -fsSL https://ftp.binance.com/electron-desktop/linux/production/latest-linux.yml)
       version=$(sed -n '/^version:/{s/^version:[[:space:]]*//;s/[[:space:]]*$//;p;q;}' <<< "$yml")
+      if [[ -z "$version" ]]; then
+        echo "Could not determine latest Binance version" >&2
+        exit 1
+      fi
       update-source-version "''${UPDATE_NIX_ATTR_PATH:-binance}" "$version"
     '';
   });

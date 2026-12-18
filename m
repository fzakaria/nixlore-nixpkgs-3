From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hpx: use GitHub releases for update script
Date: Fri, 18 Dec 2026 17:13:25 +0000
Message-ID: <604311.patch.6f2970a7cb27@nixpkgs.nixlore.dev>
In-Reply-To: <604311@nixpkgs.nixlore.dev>
References: <604311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604311/commits/6f2970a7cb27aefcba66ba5eaa7e3898a79be764
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/hp/hpx/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hp/hpx/update.sh b/pkgs/by-name/hp/hpx/update.sh
index 20121e1bdbe6..33840e336290 100755
--- a/pkgs/by-name/hp/hpx/update.sh
+++ b/pkgs/by-name/hp/hpx/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-nix-update hpx
+nix-update hpx --use-github-releases
 
 src="$(nix-build --no-out-link -A hpx.src)"
 rev="$(awk '

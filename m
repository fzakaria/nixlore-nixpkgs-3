From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: pick the highest stable version
Date: Sat, 19 Dec 2026 20:08:11 +0000
Message-ID: <604784.patch.b74cf37ddb80@nixpkgs.nixlore.dev>
In-Reply-To: <604784@nixpkgs.nixlore.dev>
References: <604784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604784/commits/b74cf37ddb80bbceb03324cdf87c6855f06d34fa
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cef-binary/update.sh b/pkgs/by-name/ce/cef-binary/update.sh
index 102c33e1828f..6155aeb4baf1 100755
--- a/pkgs/by-name/ce/cef-binary/update.sh
+++ b/pkgs/by-name/ce/cef-binary/update.sh
@@ -7,7 +7,7 @@ current_version=$(nix-instantiate --eval -E "with import ./. {}; cef-binary.vers
 
 ROOT="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
 
-version_json=$(curl --silent https://cef-builds.spotifycdn.com/index.json | jq '[.linux64.versions[] | select (.channel == "stable")][0]')
+version_json=$(curl --silent https://cef-builds.spotifycdn.com/index.json | jq '[.linux64.versions[] | select (.channel == "stable")] | max_by(.cef_version | split("+")[0] | split(".")[:3] | map(tonumber))')
 cef_version=$(echo "$version_json" | jq -r '.cef_version' | cut -d'+' -f1)
 git_revision=$(echo "$version_json" | jq -r '.cef_version' | cut -d'+' -f2 | cut -c 2-)
 chromium_version=$(echo "$version_json" | jq -r '.chromium_version')

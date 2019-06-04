From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] update-luarocks: contact only the specified server
Date: Tue, 04 Jun 2019 10:22:01 +0000
Message-ID: <62654.patch.e96712105379@nixpkgs.nixlore.dev>
In-Reply-To: <62654@nixpkgs.nixlore.dev>
References: <62654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62654/commits/e96712105379c375e0fc4c33d5c7340d71a695fd
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use --server-only instead of --server, I haven't run any testing but it
should be a bit faster as well as more deterministic.
---
 maintainers/scripts/update-luarocks-packages | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index f4b8eeac3d89..8f00a5a2f9c4 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -78,6 +78,7 @@ function convert_pkg () {
     lua_pkg_name="$2"
     server="${3:+--server=$3}"
     version="${4:-}"
+    server="${3:+--only-server=$3}"
 
     echo "looking at $lua_pkg_name (version $version) from server [$server]" >&2
     cmd="luarocks nix $server $lua_pkg_name $version"

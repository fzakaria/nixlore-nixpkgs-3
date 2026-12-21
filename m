From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] perf: fix build after Linux 7.4 update
Date: Mon, 21 Dec 2026 10:48:50 +0000
Message-ID: <605431.patch.9b56218a131d@nixpkgs.nixlore.dev>
In-Reply-To: <605431@nixpkgs.nixlore.dev>
References: <605431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605431/commits/9b56218a131d133d74f675ad4fd0842fd7569b9a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221104850.ejcY-a--RM1z255GKAqbSXWcX5n2J2C5-1AQfz-LLio@z>

(cherry picked from commit 5b75baa648752a56cf53ed497d57d1a12042aecd)
---
 pkgs/by-name/pe/perf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 52ecffffed34..32fad177f600 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation {
       substituteInPlace $x --replace /usr/lib/debug /run/current-system/sw/lib/debug
     done
 
-    substituteInPlace scripts/python/flamegraph.py \
+    substituteInPlace python/flamegraph.py \
       --replace "/usr/share/d3-flame-graph/d3-flamegraph-base.html" \
       "${d3-flame-graph-templates}/share/d3-flame-graph/d3-flamegraph-base.html"
 

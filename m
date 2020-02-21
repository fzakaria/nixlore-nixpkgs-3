From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sphinxsearch: enable parallel builds
Date: Fri, 21 Feb 2020 13:14:08 +0000
Message-ID: <80727.patch.f06174d1356f@nixpkgs.nixlore.dev>
In-Reply-To: <80727@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727/commits/f06174d1356f68feb0530eba33da25d326bd0d96
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sphinxsearch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
index cee94bc81d58..f32bcf1a6ba3 100644
--- a/pkgs/servers/search/sphinxsearch/default.nix
+++ b/pkgs/servers/search/sphinxsearch/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "1aa1mh32y019j8s3sjzn4vwi0xn83dwgl685jnbgh51k16gh6qk6";
   };
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--program-prefix=sphinxsearch-"
     "--enable-id64"

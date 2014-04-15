From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] Make the system tarball deterministic.
Date: Tue, 15 Apr 2014 14:02:33 +0000
Message-ID: <2281.patch.4b78a5b5fb85@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/4b78a5b5fb8584347999832b3c67d1276488140b
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-system-tarball.sh | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
index 2eb668115a6f..c68e3ea75e50 100644
--- a/nixos/lib/make-system-tarball.sh
+++ b/nixos/lib/make-system-tarball.sh
@@ -50,7 +50,12 @@ done
 
 mkdir -p $out/tarball
 
-tar cvJf $out/tarball/$fileName.tar.xz * $extraArgs
+
+rm ./env-vars
+
+find * ! -type d -print0 | sort -z |
+  tar -cv --mtime='1970-01-01' -T- --null -f- $extraArgs |
+  xz -c > $out/tarball/$fileName.tar.xz
 
 mkdir -p $out/nix-support
 echo $system > $out/nix-support/system

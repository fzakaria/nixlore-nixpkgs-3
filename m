From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi-toolkit: fix hardcoded nix dir
Date: Wed, 16 Dec 2026 16:13:46 +0000
Message-ID: <603252.patch.565f5754e9d1@nixpkgs.nixlore.dev>
In-Reply-To: <603252@nixpkgs.nixlore.dev>
References: <603252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603252/commits/565f5754e9d10e01abca9cce6f7e69c9d40c0526
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use $NIX_STORE_DIR instead of hardcoding /nix. Note that we don't
actually need anything in /nix apart from the store dir itself.
---
 pkgs/by-name/in/intel-oneapi-toolkit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 5eb03d4b1621..8c498499b629 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -271,7 +271,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "${glibc}/lib/"* fhs-root/lib64/
     bwrap \
       --bind fhs-root / \
-      --bind /nix /nix \
+      --bind "$NIX_STORE_DIR" "$NIX_STORE_DIR" \
       --ro-bind /bin /bin \
       --dev /dev \
       --proc /proc \

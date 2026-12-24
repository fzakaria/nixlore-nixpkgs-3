From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] dhcpcd: enable upstream tests
Date: Thu, 24 Dec 2026 09:06:08 +0000
Message-ID: <606823.patch.2ed765524d2b@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/2ed765524d2b36c61348765ef40033503ef516bd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090608.lHcvY7Bn-R5zqXly_9HczC3JWL4tGNTW2_c-XDyZ6zY@z>

---
 pkgs/by-name/dh/dhcpcd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index ea794291a901..4c8ab580fc7e 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  doCheck = true;
+
   # Hack to make installation succeed.  dhcpcd will still use /var/lib
   # at runtime.
   installFlags = [

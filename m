From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboot: docs: building netboot should specify an arch
Date: Fri, 06 Dec 2019 19:54:23 +0000
Message-ID: <75116.patch.0c0faf2a4952@nixpkgs.nixlore.dev>
In-Reply-To: <75116@nixpkgs.nixlore.dev>
References: <75116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75116/commits/0c0faf2a495267b07969fc36649841d046aff84e
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building without specifying an arch attempts to build all,
and fails.
---
 nixos/doc/manual/installation/installing-pxe.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-pxe.xml b/nixos/doc/manual/installation/installing-pxe.xml
index 94199e5e028d..ea88fbdad7e2 100644
--- a/nixos/doc/manual/installation/installing-pxe.xml
+++ b/nixos/doc/manual/installation/installing-pxe.xml
@@ -16,7 +16,7 @@
  </para>
 
 <programlisting>
-nix-build -A netboot nixos/release.nix
+nix-build -A netboot.x86_64-linux nixos/release.nix
 </programlisting>
 
  <para>

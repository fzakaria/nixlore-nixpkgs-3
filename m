From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rust: fix test condition in tcp patch
Date: Fri, 11 May 2018 14:40:03 +0000
Message-ID: <40356.patch.c5d1f8f31343@nixpkgs.nixlore.dev>
In-Reply-To: <40356@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356/commits/c5d1f8f313433154b80753b46a5de7fb3738e4b3
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/rust/patches/net-tcp-disable-tests.patch          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/patches/net-tcp-disable-tests.patch b/pkgs/development/compilers/rust/patches/net-tcp-disable-tests.patch
index 70a91ceb9d97..10713b6b7aa9 100644
--- a/pkgs/development/compilers/rust/patches/net-tcp-disable-tests.patch
+++ b/pkgs/development/compilers/rust/patches/net-tcp-disable-tests.patch
@@ -98,7 +98,7 @@ index 0f60b5b3e..9b08415e7 100644
      }
  
      #[test]
-+    #[cfg_attr(target_os = "linux", target_os = "macos", ignore)]
++    #[cfg_attr(any(target_os = "linux", target_os = "macos"), ignore)]
      fn connect_timeout_unroutable() {
          // this IP is unroutable, so connections should always time out,
          // provided the network is reachable to begin with.

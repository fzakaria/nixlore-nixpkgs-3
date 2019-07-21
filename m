From: =?utf-8?q?=C5=81ukasz_Jan_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix infinite recursion
Date: Sun, 21 Jul 2019 17:49:36 +0000
Message-ID: <65233.patch.a780caacfaa2@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233/commits/a780caacfaa2673f675bf7e6debc6e1582ec8bef
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index e71b00b7e5ea..eb1af4f9ebc4 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -17,7 +17,6 @@
 , enableThreads ? true
 , enableSmpSupport ? true
 , enableKernelPoll ? true
-, openssl ? openssl
 , javacSupport ? false, javacPackages ? [ openjdk ]
 , odbcSupport ? false, odbcPackages ? [ unixODBC ]
 , wxSupport ? true, wxPackages ? [ libGLU_combined wxGTK xorg.libX11 ]

From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsdd: add systemd-python for socket activation
Date: Wed, 23 Dec 2026 21:16:02 +0000
Message-ID: <606637.patch.5bfe206889a0@nixpkgs.nixlore.dev>
In-Reply-To: <606637@nixpkgs.nixlore.dev>
References: <606637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606637/commits/5bfe206889a03f53471e02cb048c3d6b3de22529
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wsdd uses a socket passed by systemd only if it can import the
systemd.daemon module from systemd-python. Otherwise it silently ignores
the socket, and clients that connect to it never get an answer.
---
 pkgs/by-name/ws/wsdd/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ws/wsdd/package.nix b/pkgs/by-name/ws/wsdd/package.nix
index b8b572169452..a6e1e8b0b09d 100644
--- a/pkgs/by-name/ws/wsdd/package.nix
+++ b/pkgs/by-name/ws/wsdd/package.nix
@@ -29,7 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [ python3 ];
+  buildInputs = [
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    python3.pkgs.systemd-python # needed to use a socket passed by systemd
+  ];
 
   installPhase = ''
     install -Dm0555 src/wsdd.py $out/bin/wsdd

From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/44] check if stdenv isDarwin, not if targetPlatform isDarwin
Date: Sat, 17 Mar 2018 15:41:40 +0000
Message-ID: <37254.patch.86ca043152ed@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/86ca043152ed4324bd313a0fa64efcd84914f595
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will break when cross compiling where targetPlatform might be something that's not darwin, however the build host is actually darwin.
---
 pkgs/os-specific/darwin/cctools/port.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index d8abdc2c6f84..6c2c24e9311c 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -21,6 +21,8 @@ let
     "${targetPlatform.config}-";
 in
 
+assert stdenv.isDarwin;
+
 # Non-Darwin alternatives
 assert (!hostPlatform.isDarwin) -> (maloader != null && xctoolchain != null);
 

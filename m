From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshd: fix startWhenNeeded and listenAddresses combination for ipv6
Date: Mon, 25 Feb 2019 11:28:13 +0000
Message-ID: <56340.patch.f4fcb1ec37df@nixpkgs.nixlore.dev>
In-Reply-To: <56340@nixpkgs.nixlore.dev>
References: <56340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56340/commits/f4fcb1ec37dfd0817fd6b4ac30d6447f784ef8c1
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd.socket ListenSteam option requires ipv6 address to be enclosed
in brackets, see https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream=.
---
 nixos/modules/services/networking/ssh/sshd.nix |  6 +++++-
 nixos/tests/openssh.nix                        | 15 +++++++++++++--
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index b9b5d40c4574..526008967cca 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -401,7 +401,11 @@ in
           { description = "SSH Socket";
             wantedBy = [ "sockets.target" ];
             socketConfig.ListenStream = if cfg.listenAddresses != [] then
-              map (l: "${l.addr}:${toString (if l.port != null then l.port else 22)}") cfg.listenAddresses
+            map (l:
+              (if (builtins.match ".*:.*" l.addr) != null then
+                "[${l.addr}]" else
+                l.addr) + ":" + toString (if l.port != null then l.port else 22)
+            ) cfg.listenAddresses
             else
               cfg.ports;
             socketConfig.Accept = true;
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 8b9e2170f150..a56f1ac6ae72 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -39,7 +39,11 @@ in {
 
       {
         services.openssh = {
-          enable = true; listenAddresses = [ { addr = "127.0.0.1"; port = 22; } ];
+          enable = true;
+          listenAddresses = [
+            { addr = "127.0.0.1"; port = 22; }
+            { addr = "::1"; port = 22; }
+          ];
         };
       };
 
@@ -48,7 +52,12 @@ in {
 
       {
         services.openssh = {
-          enable = true; startWhenNeeded = true; listenAddresses = [ { addr = "127.0.0.1"; port = 22; } ];
+          enable = true;
+          startWhenNeeded = true;
+          listenAddresses = [
+            { addr = "127.0.0.1"; port = 22; }
+            { addr = "::1"; port = 22; }
+          ];
         };
       };
 
@@ -98,7 +107,9 @@ in {
 
     subtest "localhost-only", sub {
       $server_localhost_only->succeed("ss -nlt | grep '127.0.0.1:22'");
+      $server_localhost_only->succeed("ss -nlt | grep '[::1]:22'");
       $server_localhost_only_lazy->succeed("ss -nlt | grep '127.0.0.1:22'");
+      $server_localhost_only_lazy->succeed("ss -nlt | grep '[::1]:22'");
     }
   '';
 })

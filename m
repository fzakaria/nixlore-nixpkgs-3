From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dnscrypt-proxy service: use mkEnableOption
Date: Sat, 07 Mar 2015 22:11:14 +0000
Message-ID: <6702.patch.8131065b6360@nixpkgs.nixlore.dev>
In-Reply-To: <6702@nixpkgs.nixlore.dev>
References: <6702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6702/commits/8131065b63601b40e21ad9e9f841b5e5fa2e0fd5
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/dnscrypt-proxy.nix     | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
index 4505ce31d0fd..b4801dc55514 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy.nix
@@ -17,17 +17,13 @@ in
 {
   options = {
     services.dnscrypt-proxy = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enable dnscrypt-proxy. The proxy relays regular DNS queries to a
-          DNSCrypt enabled upstream resolver. The traffic between the
-          client and the upstream resolver is encrypted and authenticated,
-          which may mitigate the risk of MITM attacks and third-party
-          snooping (assuming the upstream is trustworthy).
-        '';
-      };
+      enable = mkEnableOption ''
+        Enable dnscrypt-proxy. The proxy relays regular DNS queries to a
+        DNSCrypt enabled upstream resolver. The traffic between the
+        client and the upstream resolver is encrypted and authenticated,
+        which may mitigate the risk of MITM attacks and third-party
+        snooping (assuming the upstream is trustworthy).
+      '';
       localAddress = mkOption {
         default = "127.0.0.1";
         type = types.string;

From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make hostname in tests overridable
Date: Wed, 07 Aug 2019 08:34:56 +0000
Message-ID: <66257.patch.d0ef94258dff@nixpkgs.nixlore.dev>
In-Reply-To: <66257@nixpkgs.nixlore.dev>
References: <66257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66257/commits/d0ef94258dff16549846575ef217e1af2644e53c
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original form effectively forbade any NixOS configuration that is under
test to explicitly set the hostname.
---
 nixos/lib/build-vms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index 6c92aa1ffa2f..b622a4d59e89 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -67,7 +67,7 @@ rec {
             in
             { key = "ip-address";
               config =
-                { networking.hostName = m.fst;
+                { networking.hostName = mkDefault m.fst;
 
                   networking.interfaces = listToAttrs interfaces;
 

From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grsecurity module: remove reference to systemd-sysctl
Date: Fri, 03 Apr 2015 11:53:45 +0000
Message-ID: <7148.patch.2e88605a91d8@nixpkgs.nixlore.dev>
In-Reply-To: <7148@nixpkgs.nixlore.dev>
References: <7148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7148/commits/2e88605a91d871f9c16a60c4e16da12b7aca9b7a
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, that's not what the service is called, and secondly it's
most likely irrelevant to the user.
---
 nixos/modules/security/grsecurity.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index 8cd400933487..4eb5c3b990d9 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -131,9 +131,6 @@ in
             <literal>kernel.grsecurity.grsec_lock</literal> to
             non-zero as soon as all sysctl options are set. *THIS IS
             EXTREMELY IMPORTANT*!
-
-            If disabled, this also turns off the
-            <literal>systemd-sysctl</literal> service.
           '';
         };
 

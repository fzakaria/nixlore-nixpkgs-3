From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/znc: Fix confOptions.uriPrefix not being applied
Date: Sat, 20 Oct 2018 18:39:47 +0000
Message-ID: <48756.patch.1fa1bcbab0d8@nixpkgs.nixlore.dev>
In-Reply-To: <48756@nixpkgs.nixlore.dev>
References: <48756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48756/commits/1fa1bcbab0d8cdf864cbe04076cb51bc02310b44
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was overlooked on a rebase of mine on master, when I didn't realize
that in the time of me writing the znc changes this new option got
introduced.
---
 nixos/modules/services/networking/znc/options.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/znc/options.nix b/nixos/modules/services/networking/znc/options.nix
index 29d16e20318b..048dbd738630 100644
--- a/nixos/modules/services/networking/znc/options.nix
+++ b/nixos/modules/services/networking/znc/options.nix
@@ -239,6 +239,7 @@ in
         IPv4 = mkDefault true;
         IPv6 = mkDefault true;
         SSL = mkDefault c.useSSL;
+        URIPrefix = c.uriPrefix;
       };
       User.${c.userName} = {
         Admin = mkDefault true;

From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] stdenv: improve message on evaluation check (no hash changes)
Date: Sat, 17 Jan 2015 11:00:16 +0000
Message-ID: <5812.patch.e98a443e71cf@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/e98a443e71cfa041bf690ed03d5b699c15875a25
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 04c05162bb63..53940d211199 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -57,9 +57,10 @@ let
         assert (unfreeOrBroken == "Unfree" || unfreeOrBroken == "Broken");
         throw ''
           Package ‘${attrs.name}’ in ${pos'} ${whatIsWrong}, refusing to evaluate.
-          You can set
+          For `nixos-rebuild` you can set
             { nixpkgs.config.allow${unfreeOrBroken} = true; }
-          in configuration.nix to override this. If you use Nix standalone, you can add
+          in configuration.nix to override this.
+          For `nix-env` you can add
             { allow${unfreeOrBroken} = true; }
           to ~/.nixpkgs/config.nix.
         '';

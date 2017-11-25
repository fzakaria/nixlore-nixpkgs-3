From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.tests.keymap.*: increase timeouts
Date: Sat, 25 Nov 2017 07:54:51 +0000
Message-ID: <32020.patch.296d476a2bb3@nixpkgs.nixlore.dev>
In-Reply-To: <32020@nixpkgs.nixlore.dev>
References: <32020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32020/commits/296d476a2bb350035688e59b0a66313c57ab4906
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but the keymap test have been timing out relatively
often on Hydra lately, requiring manual restarts.
Perhaps some builders tend to get overloaded.
---
 nixos/tests/keymap.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index c431c1a34174..d9a86c470bb9 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -85,9 +85,9 @@ let
     testScript = ''
       sub waitCatAndDelete ($) {
         return $machine->succeed(
-          "for i in \$(seq 600); do if [ -e '$_[0]' ]; then ".
+          "for i in \$(seq 500); do if [ -e '$_[0]' ]; then ".
           "cat '$_[0]' && rm -f '$_[0]' && exit 0; ".
-          "fi; sleep 0.1; done; echo timed out after 60 seconds >&2; exit 1"
+          "fi; sleep 0.2; done; echo timed out after 100 seconds >&2; exit 1"
         );
       };
 

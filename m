From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:25 +0000
Message-ID: <8881.patch.d10818807d09@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/d10818807d09b92fe5f5acf30346e36d33058e30
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/windows/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/windows/default.nix b/pkgs/build-support/vm/windows/default.nix
index f9f1d75c70d6..e7a5e0a80714 100644
--- a/pkgs/build-support/vm/windows/default.nix
+++ b/pkgs/build-support/vm/windows/default.nix
@@ -39,7 +39,7 @@ in {
 
     postHook = ''
       PATH=/usr/bin:/bin:/usr/sbin:/sbin
-      SHELL=/bin/sh
+      SHELL=${pkgs.stdenv.shell}
       eval "$origPostHook"
     '';
 

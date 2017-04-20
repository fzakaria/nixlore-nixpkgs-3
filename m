From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ios-cross: Hack around cc-wrapper's setup hook exporting wrong $CC / $CXX
Date: Thu, 20 Apr 2017 00:50:55 +0000
Message-ID: <25047.patch.8b32ee539c44@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047/commits/8b32ee539c449f48409edba30e5e29078ae0a936
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/ios-cross/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/ios-cross/default.nix b/pkgs/os-specific/darwin/ios-cross/default.nix
index e0981d48c8c9..890db9926e43 100644
--- a/pkgs/os-specific/darwin/ios-cross/default.nix
+++ b/pkgs/os-specific/darwin/ios-cross/default.nix
@@ -41,6 +41,8 @@ in (import ../../../build-support/cc-wrapper {
           echo "You must have ${sdkVer} of the iPhone${sdkType} sdk installed at ${sdk}" >&2
           exit 1
       fi
+      echo "export CC=${prefix}-cc" >>"$out/nix-support/setup-hook"
+      echo "export CXX=${prefix}-c++" >>"$out/nix-support/setup-hook"
       # ugh
       tr '\n' ' ' < $out/nix-support/cc-cflags > cc-cflags.tmp
       mv cc-cflags.tmp $out/nix-support/cc-cflags

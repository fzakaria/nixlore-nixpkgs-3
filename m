From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix fails
Date: Wed, 02 Oct 2019 14:08:52 +0000
Message-ID: <70250.c537509798@nixpkgs.nixlore.dev>
In-Reply-To: <70250@nixpkgs.nixlore.dev>
References: <70250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70250#issuecomment-537509798
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch I think the problem is with the call to `callCabal2nix`.

I don't think `callCabal2nix` uses the `subpath` argument.  (I think those arguments are instead normal Haskell dep override arguments.)

There are two ways to fix this.  The first, and easiest, is just to use the full path to the packages.  Here's a diff from the current `bugReport.nix` file:

```diff
diff --git a/bugReport.nix b/bugReport.nix
index 5a698c3..ea9171f 100644
--- a/bugReport.nix
+++ b/bugReport.nix
@@ -10,24 +10,24 @@ let
         );
         # accelerate-llvm = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm { });
         accelerate-llvm = super.haskell.lib.dontCheck (
-          hself.callCabal2nix "accelerate-llvm" (builtins.fetchGit {
+          hself.callCabal2nix "accelerate-llvm" ((builtins.fetchGit {
             url = "https://github.com/AccelerateHS/accelerate-llvm";
             rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
-          }) { subpath = "accelerate-llvm"; }
+          }) + /accelerate-llvm) { }
         );
         # accelerate-llvm-ptx = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm-ptx { });
         accelerate-llvm-ptx = super.haskell.lib.dontCheck (
-          hself.callCabal2nix "accelerate-llvm-ptx" (builtins.fetchGit {
+          hself.callCabal2nix "accelerate-llvm-ptx" ((builtins.fetchGit {
             url = "https://github.com/AccelerateHS/accelerate-llvm";
             rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
-          }) { subpath = "accelerate-llvm-ptx"; }
+          }) + /accelerate-llvm-ptx) {}
         );
         # accelerate-llvm-native = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm-native { });
         accelerate-llvm-native = super.haskell.lib.dontCheck (
-          hself.callCabal2nix "accelerate-llvm-native" (builtins.fetchGit {
+          hself.callCabal2nix "accelerate-llvm-native" ((builtins.fetchGit {
             url = "https://github.com/AccelerateHS/accelerate-llvm";
             rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
-          }) { subpath = "accelerate-llvm-native"; }
+          }) + /accelerate-llvm-native) {}
         );
         accelerate-fft = super.haskell.lib.dontCheck (
           hself.callCabal2nix "accelerate-fft" (builtins.fetchGit {
```

With this change, the `callCabal2nix` calls should at least work now.  I didn't try actually compiling the rest, but this should hopefully get you a little further.

--------------------------------------------------

Another solution is to use `callCabal2nixWithOptions` and explicitly pass the `--subpath` option like you do when you run it by hand.

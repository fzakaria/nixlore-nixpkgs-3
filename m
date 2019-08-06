From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Tue, 06 Aug 2019 06:13:37 +0000
Message-ID: <65802.c518519587@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-518519587
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so the reason why this happens "only" with sage/java is that they use lots of (p)threads in each process? (and we run lots of those processes)  Clearly the glibc defaults regress quiate a bit in this special case... and we've had even 96-cores on Hydra, but it's great to know about this problem at least.

I confirm the build is fine on that 16-thread, using 942fbd329 (basically master) and
```diff
--- a/pkgs/applications/science/math/sage/sage-tests.nix
+++ b/pkgs/applications/science/math/sage/sage-tests.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     export HOME="$TMPDIR/sage-home"
     mkdir -p "$HOME"
-
+    export GLIBC_TUNABLES=glibc.malloc.arena_max=4 # https://github.com/NixOS/nixpkgs/pull/65802
     echo "Running sage tests with arguments ${timeSpecifier} ${patienceSpecifier} ${testArgs}"
     "sage" -t --nthreads "$NIX_BUILD_CORES" --optional=sage ${timeSpecifier} ${patienceSpecifier} ${testArgs}
   '';
```
(I used the new form [according to docs](https://www.gnu.org/software/libc/manual/html_node/Memory-Allocation-Tunables.html#Memory-Allocation-Tunables))

EDIT: re-confirmed also on the previous machine (32 threads, 32G RAM).

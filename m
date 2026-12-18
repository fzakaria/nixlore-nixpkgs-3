From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Fri, 18 Dec 2026 19:39:00 +0000
Message-ID: <604323.rc4982414271@nixpkgs.nixlore.dev>
In-Reply-To: <604323.patch.b4aa0572b302@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev> <604323.patch.b4aa0572b302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#discussion_r4982414271
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218193900.S3b-ureLIJg7OvFP8AyPJEX52lFwI1uEc33kCd8hX-I@z>

> diff --git a/pkgs/by-name/bo/bold/nix-tests.patch b/pkgs/by-name/bo/bold/nix-tests.patch
> @@ -0,0 +1,6 @@
> +--- a/test/macho.zig

nitpicky ish, but can we use a patch with more surrounding context? with zero lines of context, that means that next time someone updates this, they'll have to be *really* careful to make sure the lines in that file didn't move around. with something like
```patch
diff --git a/test/macho.zig b/test/macho.zig
index 24974877b7..fe7adc6b6c 100644
--- a/test/macho.zig
+++ b/test/macho.zig
@@ -1905,6 +1905,9 @@ fn testMergeLiterals(b: *Build, opts: Options) *Step {
 fn testMergeLiterals(b: *Build, opts: Options) *Step {
     const test_step = b.step("test-macho-merge-literals", "");

+    // Clang 21 on AArch64 materializes this constant as immediates.
+    if (opts.is_nix) return skipTestStep(test_step);
+
     const a_o = cc(b, "a.o", opts);
     a_o.addCSource(
         \\double q1() { return 1.2345; }
```
`patch` should be able to be smarter about where to apply the patch and if the relevant code has moved around.

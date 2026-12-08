From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 06:09:54 +0000
Message-ID: <555390.rc4836670235@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4836670235
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208060954.mlbCDuf75MTpF007HuVuYAkTSLJfA4Kju4Ya7JFpqck@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
> @@ -0,0 +1,80 @@
> [...]
> +   // host, cc/cxx are clang-cl (which defaults to a *-windows-msvc triple,
> +   // emits COFF, and can't drive an ELF link) — host tools must stay on plain
> +   // clang/clang++.
> +-  let hostCc: string | undefined;
> +-  let hostCxx: string | undefined;
> +-  if (msvcTarget && os !== "windows") {
> ++  let hostCc = process.env.BUN_NIX_HOST_CC || undefined;
> ++  let hostCxx = process.env.BUN_NIX_HOST_CXX || undefined;

`CC_FOR_BUILD` points to clang from `depsBuildBuild`, no need for BUN_NIX_HOST_CC/CXX.
```suggestion
+  let hostCc = process.env.CC_FOR_BUILD || undefined;
+  let hostCxx = process.env.CXX_FOR_BUILD || undefined;
```
More importantly: This patch is missing a hunk:
```
diff --git i/scripts/build/rust/units.ts w/scripts/build/rust/units.ts
index 46efb00..6f7660e 100644
--- i/scripts/build/rust/units.ts
+++ w/scripts/build/rust/units.ts
@@ -593,6 +593,8 @@ function buildScriptRunManifest(ctx: ManifestContext, unit: RustUnit): BuildScri
   const env: Record<string, string> = {
     ...ctx.baseEnv,
     ...packageEnv(unit.pkg, ctx.cargo),
+    CC: isHost ? ctx.cfg.hostCc : ctx.cfg.cc,
+    CXX: isHost ? ctx.cfg.hostCxx : ctx.cfg.cxx,
     OUT_DIR: unit.scriptOutDir!,
     TARGET: info.triple,
     HOST: plan.rustc.host,
```
Without that the rust build scripts pick up the host cc, breaking cross.
Maybe you didn't notice because aarch64 emulation is enabled on your build machine?

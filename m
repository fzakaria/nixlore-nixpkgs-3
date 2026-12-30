From: "Luvrok" <Luvrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.6.7 -> 2.7.0
Date: Wed, 30 Dec 2026 23:42:15 +0000
Message-ID: <609510.c8238313721@nixpkgs.nixlore.dev>
In-Reply-To: <609510@nixpkgs.nixlore.dev>
References: <609510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609510#issuecomment-8238313721
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux the in-app browser and office engines can't be installed in this build because `opencode-desktop` doesn't set the engine trust pins that are compiled in via `option_env!`:

- `packages/desktop/crates/browser-pane/src/source.rs` reads `OPENCODE_BROWSER_ENGINE_TRUST` and `OPENCODE_BROWSER_CEF_TRUST`; on Linux `DEV_TRUST` is `""`, so `configured()` is false, the status is `Failed(NotPublished)` and the browser pane stays disabled at runtime.
- `packages/desktop/features/office/src/engine/source.rs` does the same with `OPENCODE_OFFICE_ENGINE_TRUST`.
- Upstream's Linux desktop build exports all three (`.github/workflows/_build-desktop.yml`), with the sha256 values resolved by `.github/release/engine-feed.sh --resolve-linux-pins`.

These pins are the app's own trust check on Linux (there is no code signature, so archives are only accepted when their sha256 is compiled in); without them the feature is disabled rather than running unchecked, and upstream's release builds use the same env vars. For 2.7.0 the accepted revisions are `ENGINE_REVISION = 77` (browser `158.0.7-77`) and `OFFICE_ENGINE_REVISION = 15` (office `0.5.1-15`). Suggested change (only Linux needs pins; macOS and Windows use publisher trust):

```diff
@@ -221,4 +221,18 @@
     CARGO_PROFILE_RELEASE_LTO = "thin";
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
     ZIG = lib.getExe zig_0_17;
-  };
+  }
+  # engine trust pins are read at build time (option_env!) and default to empty
+  # on linux, which leaves the in-app browser/office engines disabled; the
+  # hashes are for ENGINE_REVISION 77 and OFFICE_ENGINE_REVISION 15 and need
+  # to be bumped together with them
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) {
+    OPENCODE_BROWSER_ENGINE_TRUST = "sha256:5b11ee81e6b48ebab5eb4523fc44d4fb6b280486321cac536e63bb2bf37ad81d";
+    OPENCODE_BROWSER_CEF_TRUST = "sha256:ee19d19d4f5c6d23def5fd7f10172f4717e8cbbd84196ebdc5eaba1ddf1af5b1";
+    OPENCODE_OFFICE_ENGINE_TRUST = "sha256:114816a21c5b99a537e521e158a3afeb18ca7344408c4c2cba43abd99a9cdc98";
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) {
+    OPENCODE_BROWSER_ENGINE_TRUST = "sha256:806c38a6e43f423a4ceaf14fa1234d3531f75d30955e0e724055f5a849ed4b7c";
+    OPENCODE_BROWSER_CEF_TRUST = "sha256:4e4bdf2fa19e9fc36b9569e9fcd842326b2c6ddf50854e177fd97357423fc9ea";
+    OPENCODE_OFFICE_ENGINE_TRUST = "sha256:a40beae0ea7aa9b3f9e47910f26e92c53649e56882ca2e032e2fa54f2946a36f";
+  };
```

The hashes are the `linux-x64` / `linux-arm64` targets from `https://opencode.ai/update/api/latest/browser-engine/opencode` (`158.0.7-77`) and `https://opencode.ai/update/api/latest/office-engine/opencode` (`0.5.1-15`). I tested the same approach on 2.6.7 through a local override and the browser starts working once these are set. Happy to adjust or split this out if you'd rather keep the bump minimal.

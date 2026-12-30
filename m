From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgp-dump: init at 0.3.0
Date: Wed, 30 Dec 2026 08:33:05 +0000
Message-ID: <609334.c8215107629@nixpkgs.nixlore.dev>
In-Reply-To: <609334@nixpkgs.nixlore.dev>
References: <609334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609334#issuecomment-8215107629
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609334](https://github.com/NixOS/nixpkgs/pull/609334)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52710894790/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · c30abbac97413ab0a98a3ec0a11fc03e814fce3b → c30abbac97413ab0a98a3ec0a11fc03e814fce3b\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base c30abbac97413ab0a98a3ec0a11fc03e814fce3b --head c30abbac97413ab0a98a3ec0a11fc03e814fce3b --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/pg/pgp-dump/package.nix b/pkgs/by-name/pg/pgp-dump/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..582ba171fc740448f5d116b1896f545ebbfe7627
--- /dev/null
+++ b/pkgs/by-name/pg/pgp-dump/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pgp-dump";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rpgp";
+    repo = "cli";
+    tag = "pgp-dump-v${finalAttrs.version}";
+    hash = "sha256-rGIHquQyhc2lSCS8Gor32J5IS4Znr93svjeeM3ToK+0=";
+  };
+
+  cargoHash = "sha256-VsS+mDGD66kxwDxKEy6oXIty11vE6KyPGsQrOhaUMhs=";
+
+  cargoBuildFlags = [
+    "--package"
+    "pgp-dump"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "pgp-dump"
+    "--package"
+    "pgp-json"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=pgp-dump-v(.*)" ];
+  };
+
+  meta = {
+    description = "Inspect OpenPGP data, packet by packet and byte by byte";
+    longDescription = ''
+      pgp-dump is a CLI tool built on rPGP that inspects OpenPGP keys,
+      signatures, and encrypted messages packet by packet and byte by byte,
+      with support for OpenPGP v6 and post-quantum cryptography.
+    '';
+    homepage = "https://github.com/rpgp/cli";
+    changelog = "https://github.com/rpgp/cli/releases/tag/pgp-dump-v${finalAttrs.version}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "pgp-dump";
+  };
+})
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ✅ · 1 package
- `pgp-dump`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `pgp-dump`

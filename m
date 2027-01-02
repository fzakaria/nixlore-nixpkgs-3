From: "WowYouCanReallyDance" <58836792+WowYouCanReallyDance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jump-rs: init at 0.1.7
Date: Sat, 02 Jan 2027 12:38:19 +0000
Message-ID: <610532.patch.5618d48b74ff@nixpkgs.nixlore.dev>
In-Reply-To: <610532@nixpkgs.nixlore.dev>
References: <610532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610532/commits/5618d48b74ff11791003daffff7861c85dbb0881
X-GitHub-Login: WowYouCanReallyDance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jump-rs/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ju/jump-rs/package.nix

diff --git a/pkgs/by-name/ju/jump-rs/package.nix b/pkgs/by-name/ju/jump-rs/package.nix
new file mode 100644
index 000000000000..3003bc35765c
--- /dev/null
+++ b/pkgs/by-name/ju/jump-rs/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jump-rs";
+  version = "0.1.7";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "WowYouCanReallyDance";
+    repo = "jump-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bXl/sb8W1xXxdOtwrUJKtqvHVGuVldlQIopDsD0Jb4Y=";
+  };
+
+  cargoHash = "sha256-+/8WTaoO7IsrO5MCObZ7sZCpR3E3dzFJd22cyRK5wpY=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Jump to a directory using a mnemonic tag";
+    homepage = "https://github.com/WowYouCanReallyDance/jump-rs";
+    changelog = "https://github.com/WowYouCanReallyDance/jump-rs/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "jump-rs";
+    maintainers = with lib.maintainers; [ WowYouCanReallyDance ];
+    platforms = lib.platforms.unix;
+  };
+})

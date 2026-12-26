From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonotype: init at 1.6.0
Date: Sat, 26 Dec 2026 17:21:52 +0000
Message-ID: <607707.patch.effe873149eb@nixpkgs.nixlore.dev>
In-Reply-To: <607707@nixpkgs.nixlore.dev>
References: <607707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607707/commits/effe873149ebda73d2391f658164ea4da70bd220
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonotype/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/mo/moonotype/package.nix

diff --git a/pkgs/by-name/mo/moonotype/package.nix b/pkgs/by-name/mo/moonotype/package.nix
new file mode 100644
index 000000000000..970be6d82e5d
--- /dev/null
+++ b/pkgs/by-name/mo/moonotype/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  installFonts,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "moonotype";
+  version = "1.6.0";
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "Cherry";
+    repo = "moonotype";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8qKhACEND1Z7RawVP4UYfpCZUol8BU9m6LE12N1X73I=";
+  };
+
+  npmDepsHash = "sha256-Kf1ZQYLr294+FvOEzx+uRvdUqguW2/tLjMvVXT74yFA=";
+
+  nativeBuildInputs = [ installFonts ];
+
+  dontNpmInstall = true;
+
+  # Remove the cache-busted duplicate generated for the website
+  preInstall = ''
+    cd dist
+    rm -f moonotype.*.woff2
+  '';
+
+  postInstall = ''
+    install -Dm644 OFL.txt -t "$out/share/doc/${finalAttrs.pname}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Font that runs Lua";
+    homepage = "https://github.com/Cherry/moonotype";
+    changelog = "https://github.com/Cherry/moonotype/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})

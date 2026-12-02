From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oleafly: init at 0.4.15
Date: Wed, 02 Dec 2026 13:38:44 +0000
Message-ID: <596607.patch.36c722ed6d1e@nixpkgs.nixlore.dev>
In-Reply-To: <596607@nixpkgs.nixlore.dev>
References: <596607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596607/commits/36c722ed6d1e830523cd15ec68b3b22716036fc3
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202133844.RMzG4hKa3lWwrkJ3vqFyauaOnlIv2aMRRNQPaEtafqk@z>

Assisted-by: Pi:gpt-6.2-sol/high
---
 pkgs/by-name/ol/oleafly/bundled-notices.nix   | 103 ++++
 pkgs/by-name/ol/oleafly/check-wasm.mjs        |  29 ++
 .../ol/oleafly/external-server-tests.rs       |  32 ++
 pkgs/by-name/ol/oleafly/font-notices.md       |  15 +
 .../ol/oleafly/generic-llamacpp-icon.patch    |  60 +++
 pkgs/by-name/ol/oleafly/lsp-smoke.py          |  99 ++++
 .../ol/oleafly/nix-managed-updater-ui.patch   | 250 ++++++++++
 .../ol/oleafly/nix-managed-updater.patch      | 108 +++++
 .../ol/oleafly/nix-quick-capture.patch        | 144 ++++++
 .../ol/oleafly/nix-sandbox-runtime.patch      | 123 +++++
 pkgs/by-name/ol/oleafly/nixpkgs-notices.md    |  25 +
 pkgs/by-name/ol/oleafly/package.nix           | 445 ++++++++++++++++++
 .../ol/oleafly/sqlite-foreign-keys.patch      |  33 ++
 .../by-name/ol/oleafly/template-copy-tests.rs |  74 +++
 pkgs/by-name/ol/oleafly/template-tests.nix    |  36 ++
 pkgs/by-name/ol/oleafly/tests.nix             | 129 +++++
 pkgs/by-name/ol/oleafly/toolchain-catalog.jq  |  15 +
 pkgs/by-name/ol/oleafly/toolchain-tests.nix   |  55 +++
 pkgs/by-name/ol/oleafly/wasm-inline.sha256    |   5 +
 pkgs/by-name/ol/oleafly/wasm-sources.md       |  61 +++
 pkgs/by-name/ol/oleafly/wasm.sha256           |   5 +
 .../ol/oleafly/writable-template-copies.patch |  23 +
 22 files changed, 1869 insertions(+)
 create mode 100644 pkgs/by-name/ol/oleafly/bundled-notices.nix
 create mode 100644 pkgs/by-name/ol/oleafly/check-wasm.mjs
 create mode 100644 pkgs/by-name/ol/oleafly/external-server-tests.rs
 create mode 100644 pkgs/by-name/ol/oleafly/font-notices.md
 create mode 100644 pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch
 create mode 100644 pkgs/by-name/ol/oleafly/lsp-smoke.py
 create mode 100644 pkgs/by-name/ol/oleafly/nix-managed-updater-ui.patch
 create mode 100644 pkgs/by-name/ol/oleafly/nix-managed-updater.patch
 create mode 100644 pkgs/by-name/ol/oleafly/nix-quick-capture.patch
 create mode 100644 pkgs/by-name/ol/oleafly/nix-sandbox-runtime.patch
 create mode 100644 pkgs/by-name/ol/oleafly/nixpkgs-notices.md
 create mode 100644 pkgs/by-name/ol/oleafly/package.nix
 create mode 100644 pkgs/by-name/ol/oleafly/sqlite-foreign-keys.patch
 create mode 100644 pkgs/by-name/ol/oleafly/template-copy-tests.rs
 create mode 100644 pkgs/by-name/ol/oleafly/template-tests.nix
 create mode 100644 pkgs/by-name/ol/oleafly/tests.nix
 create mode 100644 pkgs/by-name/ol/oleafly/toolchain-catalog.jq
 create mode 100644 pkgs/by-name/ol/oleafly/toolchain-tests.nix
 create mode 100644 pkgs/by-name/ol/oleafly/wasm-inline.sha256
 create mode 100644 pkgs/by-name/ol/oleafly/wasm-sources.md
 create mode 100644 pkgs/by-name/ol/oleafly/wasm.sha256
 create mode 100644 pkgs/by-name/ol/oleafly/writable-template-copies.patch

diff --git a/pkgs/by-name/ol/oleafly/bundled-notices.nix b/pkgs/by-name/ol/oleafly/bundled-notices.nix
new file mode 100644
index 000000000000..fc3757d89abd
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/bundled-notices.nix
@@ -0,0 +1,103 @@
+{ fetchurl }:
+
+{
+  "d2/LICENSE" = fetchurl {
+    # These npm tarballs omit the respective upstream license texts.
+    url = "https://raw.githubusercontent.com/terrastruct/d2/581c91096b62d644fb5168313142c836b7e68e74/LICENSE.txt";
+    hash = "sha256-Uk00vJ5o80A+yP7iY1SHSJVv0Slz0Lv+yWcSQZJxWwk=";
+  };
+  "excalidraw/LICENSE" = fetchurl {
+    url = "https://raw.githubusercontent.com/excalidraw/excalidraw/v0.18.1/LICENSE";
+    hash = "sha256-E1LSBP25DV5ILBMTnYSLwskwCpp941igpViiPnLQ2L4=";
+  };
+  "excalidraw/harfbuzzjs-LICENSE" = fetchurl {
+    url = "https://raw.githubusercontent.com/harfbuzz/harfbuzzjs/54e9968f3e641534eb4a2480b2c118696974a522/LICENSE";
+    hash = "sha256-yFWWWD0bfkz7TyEWXOCYiqvXLoCow6Kraq7twZZegog=";
+  };
+  "excalidraw/harfbuzz-COPYING" = fetchurl {
+    url = "https://raw.githubusercontent.com/harfbuzz/harfbuzz/e079dd20304bacd8d753eee2ceacbaa1a3978a34/COPYING";
+    hash = "sha256-uo+BDyRVwvCOLVa7SbcvN/z2jx9PreOJd8/XNyBQrWQ=";
+  };
+  "excalidraw/fonteditor-core-LICENSE" = fetchurl {
+    url = "https://raw.githubusercontent.com/kekee000/fonteditor-core/cff7621adf444a0899ba413dd9339bbcddfda4fc/LICENSE";
+    hash = "sha256-VtojSwbktG4tOtfINyHryYSThJlyx+6t+lB5MIJh8LE=";
+  };
+  # License texts only: the build script does not pin the WOFF2/Brotli commits.
+  "excalidraw/woff2-LICENSE" = fetchurl {
+    url = "https://raw.githubusercontent.com/google/woff2/v1.0.2/LICENSE";
+    hash = "sha256-1Co+Nj2Z2iK4YKt2D6o336l4HXTJ8+1jTQUQkIFhZRM=";
+  };
+  "excalidraw/brotli-LICENSE" = fetchurl {
+    url = "https://raw.githubusercontent.com/google/brotli/v1.0.9/LICENSE";
+    hash = "sha256-PRgACONpIqTo2uwRw0x68mT+1ZYtB5JK6pKMOOhmPJQ=";
+  };
+  "excalidraw/fonts/Assistant-OFL.txt" = fetchurl {
+    url = "https://raw.githubusercontent.com/google/fonts/38f49ace70adb7c6cfa5953562eba3fd59a01cb7/ofl/assistant/OFL.txt";
+    hash = "sha256-fq9igs+rEiuZ/9YqEi/Ce2w8jyxltW/5s6JbrbxkiH0=";
+  };
+  "excalidraw/fonts/Cascadia-OFL.txt" = fetchurl {
+    url = "https://raw.githubusercontent.com/microsoft/cascadia-code/v2407.24/LICENSE";
+    hash = "sha256-UYgs0826ThbyIPRN2wimNcOMROpuCXXbJXT0vm+Vgjg=";
+  };
+  "excalidraw/fonts/Lilita-OFL.txt" = fetchurl {
+    url = "https://raw.githubusercontent.com/google/fonts/38f49ace70adb7c6cfa5953562eba3fd59a01cb7/ofl/lilitaone/OFL.txt";
+    hash = "sha256-JV1d67uA6y6nYmRDEfJmonnod48AFWZVpRbit3gaY+E=";
+  };
+  "excalidraw/fonts/Nunito-OFL.txt" = fetchurl {
+    url = "https://raw.githubusercontent.com/google/fonts/38f49ace70adb7c6cfa5953562eba3fd59a01cb7/ofl/nunito/OFL.txt";
+    hash = "sha256-WA33bJWh7Fq4eM6yW7PYXGoHaATpyXDIxpcq6ndf32U=";
+  };
+  "excalidraw/fonts/Virgil-OFL.md" = fetchurl {
+    url = "https://raw.githubusercontent.com/excalidraw/virgil/3d4c829dc85b455d4646631ac52bc1517df04217/LICENSE.md";
+    hash = "sha256-o6yc3GXvME/7CV2MyHfuk78b/6iCaWk81C3fABZQ/9A=";
+  };
+  "excalidraw/fonts/Xiaolai-OFL.txt" = fetchurl {
+    url = "https://raw.githubusercontent.com/lxgw/kose-font/482c704d8ff0a08c8ea3245ceb168c2e37e50d36/OFL.txt";
+    hash = "sha256-Dffgm+TCyFCki9i+uc1ks0Oq1JzV0/bPsq0uPSilbKQ=";
+  };
+  "hunspell-asm/hunspell-NOTICE" = fetchurl {
+    url = "https://raw.githubusercontent.com/hunspell/hunspell/v1.6.2/license.hunspell";
+    hash = "sha256-QiGY2NLzEY+OKwbbKwu+z8XxULDTyIGR+phNbI2v1CA=";
+  };
+  "hunspell-asm/hunspell-COPYING.LESSER" = fetchurl {
+    url = "https://raw.githubusercontent.com/hunspell/hunspell/v1.6.2/COPYING.LESSER";
+    hash = "sha256-2n6rt7r999OuXp8iOqW9we7ORaxWncIbOwN1ILRGR2g=";
+  };
+  "hunspell-asm/hunspell-COPYING" = fetchurl {
+    url = "https://raw.githubusercontent.com/hunspell/hunspell/v1.6.2/COPYING";
+    hash = "sha256-jOtLnuWt7d5Hsx6XXB2QxzrSe2sWWh3NgMfFRetluQM=";
+  };
+  "hunspell-asm/hunspell-COPYING.MPL" = fetchurl {
+    url = "https://raw.githubusercontent.com/hunspell/hunspell/v1.6.2/COPYING.MPL";
+    hash = "sha256-U2kqLtbGosbsmzLdC4IN+ukeCh/N9iXKntC9+HBfzE8=";
+  };
+  "unimath/LPPL-1.3c.txt" = fetchurl {
+    url = "https://www.latex-project.org/lppl/lppl-1-3c.txt";
+    hash = "sha256-wa5uF5ptKLvVxIP7rMdErMdeki1ZgoHcM5CqsmEm4WM=";
+  };
+  # Exact package versions from src-tauri/resources/dictionary-packs.json.
+  "dictionaries/de_DE/LICENSE" = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/dictionary-de@3.0.0/license";
+    hash = "sha256-A6vyAsbiB9QfBUCDyvzLsXSjD2szDqjbo67vCiecuD4=";
+  };
+  "dictionaries/en_AU/LICENSE" = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/dictionary-en-au@3.0.0/license";
+    hash = "sha256-UQo3oTrpLNJZiSEYNLNCdH1rlrzrgMSDAeTRUUL9bQo=";
+  };
+  "dictionaries/en_GB/LICENSE" = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/dictionary-en-gb@3.0.0/license";
+    hash = "sha256-gbZENHtAgEwlgRJn776gJKMLK7FkL++pycUPewu8tn8=";
+  };
+  "dictionaries/en_US/LICENSE" = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/dictionary-en@4.0.0/license";
+    hash = "sha256-Kn6Niuno+syEgYVGriqNg67F6cgKZ1/3iazRwzi1Oz0=";
+  };
+  "dictionaries/fr_FR/LICENSE" = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/dictionary-fr@3.0.0/license";
+    hash = "sha256-DHha68eq6KoAuBY+mzIZqHhamQC3HoVHUgTkilZRztQ=";
+  };
+  "dictionaries/fr_FR/MPL-2.0.txt" = fetchurl {
+    url = "https://www.mozilla.org/media/MPL/2.0/index.815ca599c9df.txt";
+    hash = "sha256-+rPda9qyJvHAhjCx3ZF+Efy07F4eAg4sFvg6ChOGPoU=";
+  };
+}
diff --git a/pkgs/by-name/ol/oleafly/check-wasm.mjs b/pkgs/by-name/ol/oleafly/check-wasm.mjs
new file mode 100644
index 000000000000..ea58b34869ba
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/check-wasm.mjs
@@ -0,0 +1,29 @@
+import assert from "node:assert/strict";
+import { createHash } from "node:crypto";
+import { readdirSync, readFileSync } from "node:fs";
+import { join } from "node:path";
+
+const [output, standaloneManifest, inlineManifest] = process.argv.slice(2);
+const expectedHashes = (path) =>
+  readFileSync(path, "utf8").trim().split("\n").map((line) => line.split(/\s+/, 1)[0]).sort();
+const hash = (bytes) => createHash("sha256").update(bytes).digest("hex");
+
+const standalone = [];
+const inline = new Set();
+for (const entry of readdirSync(output, { recursive: true, withFileTypes: true })) {
+  if (!entry.isFile()) continue;
+  const path = join(entry.parentPath, entry.name);
+  if (path.endsWith(".wasm")) {
+    standalone.push(hash(readFileSync(path)));
+  } else if (/\.(?:[cm]?js|html)$/.test(path)) {
+    const content = readFileSync(path, "utf8");
+    // Vite's upstream bundles encode inline modules as base64 strings or data URLs.
+    for (const [payload] of content.matchAll(/AGFzbQEAAA[A-Za-z0-9+/]*={0,2}/g)) {
+      inline.add(hash(Buffer.from(payload, "base64")));
+    }
+  }
+}
+
+assert.deepEqual(standalone.sort(), expectedHashes(standaloneManifest), "standalone WASM in Vite output");
+assert.deepEqual([...inline].sort(), expectedHashes(inlineManifest), "inline WASM in Vite output");
+console.log(`Verified ${standalone.length} standalone and ${inline.size} distinct inline WASM modules`);
diff --git a/pkgs/by-name/ol/oleafly/external-server-tests.rs b/pkgs/by-name/ol/oleafly/external-server-tests.rs
new file mode 100644
index 000000000000..663797ba7ea0
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/external-server-tests.rs
@@ -0,0 +1,32 @@
+//! Additional checks run alongside upstream's external-server unit tests.
+use super::*;
+
+#[test]
+fn packaged_servers_report_their_versions_and_typst_line() {
+    for (kind, variable, expected) in [
+        (LanguageServiceKind::TexLab, "OLEAFLY_TEXLAB", "NIX_CHECK_TEXLAB_VERSION"),
+        (LanguageServiceKind::Tinymist, "OLEAFLY_TINYMIST", "NIX_CHECK_TINYMIST_VERSION"),
+    ] {
+        let path = PathBuf::from(std::env::var_os(variable).unwrap());
+        // Probe the actual immutable dependency, without bypassing the resolver's
+        // security policy. Nix user namespaces can map its owner to nobody.
+        let probed = probe(kind, &path, PROBE_TIMEOUT)
+            .map_err(|failure| failure.message)
+            .unwrap();
+        assert_eq!(probed.version.to_string(), std::env::var(expected).unwrap());
+
+        // A builder-owned copy lets the real resolver run with its ownership
+        // checks intact. fs::copy preserves executable mode and embedded RPATHs.
+        let directory = tempfile::tempdir().unwrap();
+        let executable = directory.path().join(program_name(kind));
+        std::fs::copy(&path, &executable).unwrap();
+        let server = resolve(kind, executable.as_os_str(), PROBE_TIMEOUT).unwrap();
+        assert_eq!(server.version, probed.version);
+        if kind == LanguageServiceKind::Tinymist {
+            let typst = ToolchainVersion::parse(&std::env::var("NIX_CHECK_TYPST_VERSION").unwrap())
+                .unwrap();
+            server.check_typst(&typst).unwrap();
+            assert!(server.check_typst(&ToolchainVersion::parse("999.0.0").unwrap()).is_err());
+        }
+    }
+}
diff --git a/pkgs/by-name/ol/oleafly/font-notices.md b/pkgs/by-name/ol/oleafly/font-notices.md
new file mode 100644
index 000000000000..96ef2e133ad5
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/font-notices.md
@@ -0,0 +1,15 @@
+# Drawing fonts
+
+Cascadia Code and Liberation Sans are the Nixpkgs fonts, encoded as WOFF2 for
+Excalidraw. Their copyright and SIL Open Font License 1.1 notices are in
+`Cascadia-OFL.txt` and `LiberationSans-OFL.txt`.
+
+The remaining families ship through [Excalidraw 0.18.1](https://github.com/excalidraw/excalidraw/tree/v0.18.1/packages/excalidraw/fonts):
+Assistant, Lilita One, Nunito, Virgil and Xiaolai have corresponding OFL
+notices here; Comic Shanns embeds its MIT notice in the font name table.
+Excalifont is derived from Virgil. Its [copyright and OFL notice](https://github.com/excalidraw/excalidraw/blob/v0.18.1/packages/excalidraw/fonts/Excalifont/index.ts)
+identify Excalidraw (2024), Your Own Font Foundry (Virgil), and the designer
+Ján Filípek / DizajnDesign (Excalifont modifications); the OFL text is also
+included with the Virgil notice.
+
+PDF.js fonts are separate, with notices in `../../pdfjs-dist/standard_fonts/`.
diff --git a/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch b/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch
new file mode 100644
index 000000000000..48ac4de2a31d
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch
@@ -0,0 +1,60 @@
+--- a/src/components/ai/ProviderLogo.tsx
++++ b/src/components/ai/ProviderLogo.tsx
+@@ -17,7 +17,7 @@
+   Volcengine,
+ } from "@lobehub/icons";
+ import type { IconType } from "@lobehub/icons";
+-import { LlamaCppBrandIcon } from "@/components/settings/IntegrationBrandIcons";
++import { Server } from "lucide-react";
+ 
+ // Provider id -> lobe icon. Brands that ship a distinct multi-color mark use
+ // their `.Color` subcomponent; brands whose official mark is already a
+@@ -55,7 +55,7 @@
+ export function ProviderLogo({ providerId, size = 18 }: Readonly<{ providerId: string; size?: number }>) {
+   const Icon = ICONS[providerId];
+   if (Icon) return <Icon size={size} />;
+-  if (providerId === "llamacpp") return <LlamaCppBrandIcon size={size} className="shrink-0 text-foreground" />;
++  if (providerId === "llamacpp") return <Server size={size} className="shrink-0 text-foreground" aria-hidden="true" />;
+   const letter = (providerId.trim()[0] ?? "?").toUpperCase();
+   return (
+     <span
+--- a/src/components/ai/ProviderLogo.test.tsx
++++ b/src/components/ai/ProviderLogo.test.tsx
+@@ -12,13 +12,18 @@
+   });
+ 
+   it("draws the brand mark for each common custom provider", () => {
+-    for (const providerId of ["llamacpp", "qwen", "kimi", "zhipu", "siliconflow", "volcengine-ark"]) {
++    for (const providerId of ["qwen", "kimi", "zhipu", "siliconflow", "volcengine-ark"]) {
+       const { container, unmount } = render(<ProviderLogo providerId={providerId} />);
+       expect(container.querySelector("span")).toBeNull();
+       unmount();
+     }
+   });
+ 
++  it("uses a generic server icon for llama.cpp", () => {
++    const { container } = render(<ProviderLogo providerId="llamacpp" />);
++    expect(container.querySelector("svg.lucide-server")).not.toBeNull();
++  });
++
+   it("draws a stable coloured letter tile for a custom provider", () => {
+     const first = render(<ProviderLogo providerId="lab-llm" size={20} />);
+     const tile = first.container.querySelector("span") as HTMLElement;
+--- a/src/components/settings/IntegrationBrandIcons.tsx
++++ b/src/components/settings/IntegrationBrandIcons.tsx
+@@ -23,15 +23,6 @@
+   );
+ }
+ 
+-export function LlamaCppBrandIcon({ className, size }: BrandIconProps) {
+-  return (
+-    <BrandSvg className={className} size={size} viewBox="0 0 600 600">
+-      <path d="M600 392L504.249 558L504.137 557.929C487.252 584.069 458.193 600 426.864 600H120L240 392H600Z" />
+-      <path d="M240 392H0L199.602 46.0254C216.032 17.5463 246.411 3.25756e-05 279.29 0H466.154L240 392Z" />
+-    </BrandSvg>
+-  );
+-}
+-
+ export function AlphaXivBrandIcon({ className }: BrandIconProps) {
+   return (
+     <BrandSvg className={className} viewBox="0 0 718.41 504.47">
diff --git a/pkgs/by-name/ol/oleafly/lsp-smoke.py b/pkgs/by-name/ol/oleafly/lsp-smoke.py
new file mode 100644
index 000000000000..7330afa06bdf
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/lsp-smoke.py
@@ -0,0 +1,99 @@
+"""Offline LSP lifecycle test for the configured, Nix-built language servers."""
+import json
+import os
+from pathlib import Path
+import signal
+import subprocess
+import tempfile
+
+
+def smoke(kind, command, workspace, language, text, expected_symbol):
+    with tempfile.TemporaryFile() as errors:
+        process = subprocess.Popen(
+            command, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
+            stderr=errors, start_new_session=True,
+        )
+
+        def send(message):
+            body = json.dumps({"jsonrpc": "2.0", **message}).encode()
+            process.stdin.write(f"Content-Length: {len(body)}\r\n\r\n".encode() + body)
+            process.stdin.flush()
+
+        def response(request_id):
+            while True:
+                headers = {}
+                while True:
+                    line = process.stdout.readline()
+                    if not line:
+                        raise RuntimeError(f"{kind} exited before replying")
+                    if line in (b"\r\n", b"\n"):
+                        break
+                    key, value = line.decode().split(":", 1)
+                    headers[key.lower()] = value.strip()
+                length = int(headers["content-length"])
+                if not 0 < length <= 16 * 1024 * 1024:
+                    raise RuntimeError(f"{kind} sent an invalid message length")
+                body = process.stdout.read(length)
+                message = json.loads(body)
+                if "method" in message and "id" in message:
+                    # No editor-provided configuration or client extensions.
+                    result = [] if message["method"] == "workspace/configuration" else None
+                    send({"id": message["id"], "result": result})
+                elif message.get("id") == request_id:
+                    assert "error" not in message, message
+                    return message.get("result")
+
+        signal.alarm(45)
+        try:
+            send({"id": 1, "method": "initialize", "params": {
+                "processId": os.getpid(), "rootUri": workspace.as_uri(),
+                "workspaceFolders": [{"uri": workspace.as_uri(), "name": "smoke"}],
+                "capabilities": {},
+                "initializationOptions": {"exportPdf": "never", "compileStatus": "disable"}
+                if kind == "tinymist" else {},
+            }})
+            initialized = response(1)
+            assert isinstance(initialized.get("capabilities"), dict), initialized
+            send({"method": "initialized", "params": {}})
+            document = workspace / ("main.typ" if kind == "tinymist" else "main.tex")
+            document.write_text(text)
+            send({"method": "textDocument/didOpen", "params": {"textDocument": {
+                "uri": document.as_uri(), "languageId": language, "version": 1, "text": text,
+            }}})
+            send({"id": 2, "method": "textDocument/documentSymbol", "params": {
+                "textDocument": {"uri": document.as_uri()},
+            }})
+            symbols = response(2)
+            assert isinstance(symbols, list), symbols
+            assert any(expected_symbol in symbol["name"] for symbol in symbols), symbols
+            send({"id": 3, "method": "shutdown", "params": None})
+            response(3)
+            send({"method": "exit"})
+            process.wait(timeout=10)
+            assert process.returncode == 0, process.returncode
+            print(f"{kind}: initialize, document symbols, shutdown passed")
+        except BaseException:
+            errors.seek(0)
+            print(errors.read().decode(errors="replace"))
+            raise
+        finally:
+            signal.alarm(0)
+            if process.poll() is None:
+                os.killpg(process.pid, signal.SIGKILL)
+                process.wait()
+
+
+def timed_out(_signal, _frame):
+    raise TimeoutError("language server did not respond within 45 seconds")
+
+
+signal.signal(signal.SIGALRM, timed_out)
+for kind, argument, language, text in [
+    ("texlab", "run", "latex",
+     "\\documentclass{article}\n\\begin{document}\n\\section{SmokeHeading}\n\\end{document}\n"),
+    ("tinymist", "lsp", "typst", "= SmokeHeading\n"),
+]:
+    workspace = Path.cwd() / kind
+    workspace.mkdir()
+    smoke(kind, [os.environ[f"OLEAFLY_{kind.upper()}"], argument], workspace, language, text,
+          "SmokeHeading")
diff --git a/pkgs/by-name/ol/oleafly/nix-managed-updater-ui.patch b/pkgs/by-name/ol/oleafly/nix-managed-updater-ui.patch
new file mode 100644
index 000000000000..9baf2a529fcc
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/nix-managed-updater-ui.patch
@@ -0,0 +1,250 @@
+--- a/src/components/layout/ChangelogDialog.tsx
++++ b/src/components/layout/ChangelogDialog.tsx
+@@ -10,6 +10,7 @@
+ import { compareVersions, tauriReleasePageFetcher, useReleaseHistory } from "@/lib/release-history";
+ import { appVersion } from "@/lib/tauri";
+ import { openUpdateWindow } from "@/lib/updater";
++import { NIX_UPDATE_LABEL, updatesManagedByNix } from "@/lib/distribution-updates";
+
+ export function ChangelogView({
+   titleId,
+@@ -65,7 +66,7 @@
+         {behind && (
+           <Button size="sm" onClick={onUpdate} className="shrink-0">
+             <CircleArrowDown aria-hidden="true" className="size-3.5" />
+-            {t(($) => $.shell.updateChecker.updateNow)}
++            {updatesManagedByNix() ? NIX_UPDATE_LABEL : t(($) => $.shell.updateChecker.updateNow)}
+           </Button>
+         )}
+         <button
+--- a/src/components/layout/UpdateChecker.tsx
++++ b/src/components/layout/UpdateChecker.tsx
+@@ -7,6 +7,7 @@
+ import { Button } from "@/components/ui/button";
+ import { Markdown } from "@/components/ui/markdown";
+ import { installUpdate, runUpdateCheck, updateRoute } from "@/lib/updater";
++import { NIX_UPDATE_MESSAGE, updatesManagedByNix } from "@/lib/distribution-updates";
+ import { logError } from "@/lib/log";
+ import { useUpdatesStore } from "@/store/updates";
+ import { Progress } from "@/components/ui/progress";
+@@ -32,7 +33,7 @@
+   const route = useUpdatesStore((s) => s.route);
+
+   useEffect(() => {
+-    if (supported) void updateRoute();
++    if (supported && !updatesManagedByNix()) void updateRoute();
+   }, [supported]);
+
+   const releaseNotes = () => void open(RELEASES_URL);
+@@ -57,6 +58,10 @@
+     }
+   };
+
++  if (updatesManagedByNix()) {
++    return <p className={cn("text-xs text-muted-foreground", className)}>{NIX_UPDATE_MESSAGE}</p>;
++  }
++
+   if (!supported || route === "flatpak") {
+     return (
+       <p data-testid="update-checker-note" className={cn("text-xs text-muted-foreground", className)}>
+--- a/src/components/layout/UpdateChecker.test.tsx
++++ b/src/components/layout/UpdateChecker.test.tsx
+@@ -39,6 +39,19 @@
+ });
+
+ describe("UpdateChecker", () => {
++  it("shows Nix update guidance instead of vendor controls", () => {
++    vi.stubEnv("VITE_OLEAFLY_NIX_MANAGED_UPDATES", "1");
++    try {
++      render(<UpdateChecker />);
++      expect(screen.getByText(/Update Oleafly through Nix/)).toBeInTheDocument();
++      expect(screen.queryByRole("button")).not.toBeInTheDocument();
++      expect(mocks.runUpdateCheck).not.toHaveBeenCalled();
++      expect(mocks.updateRoute).not.toHaveBeenCalled();
++    } finally {
++      vi.unstubAllEnvs();
++    }
++  });
++
+   it("says nothing can be checked outside the desktop app", () => {
+     mocks.isTauri.mockReturnValue(false);
+     render(<UpdateChecker />);
+--- a/src/components/layout/UpdateWindow.tsx
++++ b/src/components/layout/UpdateWindow.tsx
+@@ -6,6 +6,8 @@
+ import { UpdateDialog, type UpdatePhase } from "@/components/layout/UpdateDialog";
+ import { loadReleaseNotesRenderer, openableReleaseLink } from "@/components/layout/ReleaseNotes";
+ import { findUpdate, installUpdate, openSoftwareCenter, updateRoute } from "@/lib/updater";
++import { NIX_UPDATE_LABEL, NIX_UPDATE_MESSAGE, updatesManagedByNix } from "@/lib/distribution-updates";
++import { Button } from "@/components/ui/button";
+ import { tauriReleasePageFetcher, useReleaseHistory } from "@/lib/release-history";
+ import { decodeAppError, describeError } from "@/lib/app-error";
+ import { logError } from "@/lib/log";
+@@ -24,6 +26,21 @@
+ // (from the menu) keeps the window open to report "up to date"; the automatic
+ // path closes silently when there is nothing to install.
+ export function UpdateWindow() {
++  if (updatesManagedByNix()) {
++    return (
++      <section className="grid h-screen place-content-center gap-4 rounded-xl bg-popover p-8 text-center text-popover-foreground">
++        <h1 className="text-lg font-semibold">{NIX_UPDATE_LABEL}</h1>
++        <p>{NIX_UPDATE_MESSAGE}</p>
++        <Button className="justify-self-center" onClick={() => void getCurrentWindow().close()}>
++          {i18n.t(($) => $.common.actions.close)}
++        </Button>
++      </section>
++    );
++  }
++  return <VendorUpdateWindow />;
++}
++
++function VendorUpdateWindow() {
+   const manual = new URLSearchParams(window.location.search).get("manual") === "1";
+   const [phase, setPhase] = useState<UpdatePhase>("checking");
+   const [update, setUpdate] = useState<Update | null>(null);
+--- a/src/components/layout/UpdateWindow.test.tsx
++++ b/src/components/layout/UpdateWindow.test.tsx
+@@ -41,6 +41,21 @@
+ });
+ afterEach(() => { cleanup(); window.history.replaceState({}, "", "/"); });
+
++it("shows Nix update guidance in the manual window without invoking the updater", () => {
++  vi.stubEnv("VITE_OLEAFLY_NIX_MANAGED_UPDATES", "1");
++  try {
++    render(<UpdateWindow />);
++    expect(screen.getByText(/Update Oleafly through Nix/)).toBeInTheDocument();
++    expect(screen.queryByRole("button", { name: enShell.updateChecker.updateNow })).not.toBeInTheDocument();
++    expect(mocks.invoke).not.toHaveBeenCalled();
++    expect(mocks.findUpdate).not.toHaveBeenCalled();
++    fireEvent.click(screen.getByRole("button", { name: enCommon.actions.close }));
++    expect(mocks.close).toHaveBeenCalledOnce();
++  } finally {
++    vi.unstubAllEnvs();
++  }
++});
++
+ it("keeps installation single-flight and restores close controls after failure", async () => {
+   let fail!: (error: Error) => void;
+   let progress!: (percent: number) => void;
+--- a/src/features/collab/sharing/CollabPane.tsx
++++ b/src/features/collab/sharing/CollabPane.tsx
+@@ -57,6 +57,7 @@
+ import { logError } from "@/lib/log";
+ import { requestRestart } from "@/lib/quit-flush";
+ import { openUpdateWindow } from "@/lib/updater";
++import { NIX_UPDATE_LABEL, updatesManagedByNix } from "@/lib/distribution-updates";
+ import { useNow } from "@/hooks/use-now";
+ import { useSidebarViewMemory } from "@/hooks/use-sidebar-view-memory";
+ import { useFilesStore } from "@/store/files";
+@@ -469,7 +470,7 @@
+           ) : null}
+           {entry.kind === "clientTooOld" ? (
+             <Button type="button" variant="ghost" size="sm" className="h-6 px-1.5 text-xs" onClick={checkForUpdates}>
+-              {t(($) => $.shell.updateChecker.check)}
++              {updatesManagedByNix() ? NIX_UPDATE_LABEL : t(($) => $.shell.updateChecker.check)}
+             </Button>
+           ) : null}
+           {entry.kind === "serverChanged" ? (
+@@ -595,7 +596,7 @@
+         <p className="text-muted-foreground">{t(($) => $.collab.activity.clientTooOld, { server })}</p>
+         <PopoverClose asChild>
+           <Button type="button" variant="outline" size="sm" className={button} onClick={checkForUpdates}>
+-            {t(($) => $.shell.updateChecker.check)}
++            {updatesManagedByNix() ? NIX_UPDATE_LABEL : t(($) => $.shell.updateChecker.check)}
+           </Button>
+         </PopoverClose>
+       </>
+--- /dev/null
++++ b/src/lib/distribution-updates.ts
+@@ -0,0 +1,6 @@
++export const NIX_UPDATE_MESSAGE = "Update Oleafly through Nix using your usual system, profile, or flake update workflow.";
++export const NIX_UPDATE_LABEL = "Update through Nix";
++
++export function updatesManagedByNix(): boolean {
++  return import.meta.env.VITE_OLEAFLY_NIX_MANAGED_UPDATES === "1";
++}
+--- a/src/lib/updater.ts
++++ b/src/lib/updater.ts
+@@ -5,6 +5,8 @@
+ import { logError } from "@/lib/log";
+ import { type UpdateRoute, useUpdatesStore } from "@/store/updates";
+
++import { NIX_UPDATE_MESSAGE, updatesManagedByNix } from "@/lib/distribution-updates";
++
+ const UPDATE_WINDOW_LABEL = "update";
+
+ // Talks to the GitHub Releases `latest.json` (configured in tauri.conf.json),
+@@ -43,7 +45,7 @@
+ export const openSoftwareCenter = () => invoke<void>("open_software_center");
+
+ export async function findUpdate(): Promise<Update | null> {
+-  if (!isTauri()) return null;
++  if (updatesManagedByNix() || !isTauri()) return null;
+   const route = useUpdatesStore.getState().route ?? (await updateRoute());
+   if (route === "flatpak") return null;
+   checking ??= check({ timeout: 15000 }).then((update) => update ?? null).finally(() => { checking = null; });
+@@ -54,6 +56,7 @@
+   update: Update,
+   onProgress?: (percent: number) => void,
+ ): Promise<void> {
++  if (updatesManagedByNix()) throw new Error(NIX_UPDATE_MESSAGE);
+   let total = 0;
+   let downloaded = 0;
+   const channel = new Channel<DownloadEvent>();
+@@ -81,6 +84,7 @@
+ }
+
+ export async function runUpdateCheck({ rethrow = false }: { rethrow?: boolean } = {}): Promise<Update | null> {
++  if (updatesManagedByNix()) return null;
+   inFlight ??= (async () => {
+     const store = useUpdatesStore.getState();
+     try {
+@@ -103,7 +107,7 @@
+ }
+
+ export async function openUpdateWindow(opts: { manual?: boolean } = {}): Promise<void> {
+-  if (!isTauri()) return;
++  if (!isTauri() || (updatesManagedByNix() && !opts.manual)) return;
+   const existing = await WebviewWindow.getByLabel(UPDATE_WINDOW_LABEL);
+   if (existing) {
+     await existing.setFocus();
+@@ -128,7 +132,7 @@
+ }
+
+ export function checkForUpdatesOnStartup(): void {
+-  if (import.meta.env.DEV || import.meta.env.VITE_E2E_HOOKS === "1") return;
++  if (updatesManagedByNix() || import.meta.env.DEV || import.meta.env.VITE_E2E_HOOKS === "1") return;
+   void (async () => {
+     if ((await updateRoute()) === "flatpak") return;
+     const update = await runUpdateCheck();
+--- a/src/lib/updater.test.ts
++++ b/src/lib/updater.test.ts
+@@ -390,6 +390,28 @@
+   });
+ });
+
++describe("Nix-managed updates", () => {
++  it("never calls the vendor plugin or updater IPC, even after a manual check", async () => {
++    vi.stubEnv("VITE_OLEAFLY_NIX_MANAGED_UPDATES", "1");
++    vi.stubEnv("VITE_E2E_HOOKS", "0");
++    vi.stubEnv("DEV", false);
++    try {
++      checkForUpdatesOnStartup();
++      expect(await findUpdate()).toBeNull();
++      expect(await runUpdateCheck({ rethrow: true })).toBeNull();
++      await expect(installUpdate({ rid: 5 } as Update)).rejects.toThrow("through Nix");
++      await openUpdateWindow();
++      expect(WebviewWindow).not.toHaveBeenCalled();
++      await openUpdateWindow({ manual: true });
++      expect(WebviewWindow).toHaveBeenCalledOnce();
++      expect(check).not.toHaveBeenCalled();
++      expect(invoke).not.toHaveBeenCalled();
++    } finally {
++      vi.unstubAllEnvs();
++    }
++  });
++});
++
+ describe("checkForUpdatesOnStartup", () => {
+   it("opens the update window when a release build finds an update", async () => {
+     vi.stubEnv("DEV", false);
diff --git a/pkgs/by-name/ol/oleafly/nix-managed-updater.patch b/pkgs/by-name/ol/oleafly/nix-managed-updater.patch
new file mode 100644
index 000000000000..f2ad4077d401
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/nix-managed-updater.patch
@@ -0,0 +1,108 @@
+--- a/src-tauri/capabilities/default.json
++++ b/src-tauri/capabilities/default.json
+@@ -23,7 +23,6 @@
+     "shell:allow-open",
+     "os:default",
+     "clipboard-manager:allow-read-text",
+-    "clipboard-manager:allow-write-text",
+-    "updater:allow-check"
++    "clipboard-manager:allow-write-text"
+   ]
+ }
+--- a/src-tauri/capabilities/update.json
++++ b/src-tauri/capabilities/update.json
+@@ -1,7 +1,7 @@
+ {
+   "$schema": "../gen/schemas/desktop-schema.json",
+   "identifier": "update",
+-  "description": "The update window: it checks for the update, opens release notes and closes itself. Downloads and installs go through the app's own update commands.",
++  "description": "The update window displays the Nix update instructions.",
+   "windows": ["update"],
+   "permissions": [
+     "core:default",
+@@ -12,7 +12,6 @@
+     "core:window:allow-set-title",
+     "core:window:allow-start-dragging",
+     "shell:allow-open",
+-    "os:default",
+-    "updater:allow-check"
++    "os:default"
+   ]
+ }
+--- a/src-tauri/src/lib.rs
++++ b/src-tauri/src/lib.rs
+@@ -664,7 +664,7 @@
+ 
+     #[cfg(desktop)]
+     {
+-        if flatpak::app_id().is_none() {
++        if !updater::NIX_MANAGED && flatpak::app_id().is_none() {
+             builder = builder.plugin(tauri_plugin_updater::Builder::new().build());
+         }
+         builder = builder.plugin(tauri_plugin_process::init());
+--- a/src-tauri/src/updater.rs
++++ b/src-tauri/src/updater.rs
+@@ -9,6 +9,9 @@
+ use tauri::{ipc::Channel, Manager, Resource, ResourceId, Runtime, State, Url, Webview};
+ use tokio::sync::{oneshot, watch};
+ 
++pub const NIX_MANAGED: bool = option_env!("OLEAFLY_NIX_MANAGED_UPDATES").is_some();
++const NIX_UPDATE_MESSAGE: &str = "Update Oleafly through Nix.";
++
+ const DOWNLOAD_IDLE_TIMEOUT: Duration = Duration::from_secs(60);
+ const DOWNLOAD_TOTAL_TIMEOUT: Duration = Duration::from_secs(2 * 60 * 60);
+ const SETTLEMENT_TIMEOUT: Duration = Duration::from_secs(3 * 60);
+@@ -365,6 +368,9 @@
+     rid: ResourceId,
+     on_event: Channel<DownloadEvent>,
+ ) -> Result<ResourceId, String> {
++    if NIX_MANAGED {
++        return Err(NIX_UPDATE_MESSAGE.into());
++    }
+     require_window(webview.label(), webview.window().label(), true)?;
+     if state.downloading.swap(true, Ordering::AcqRel) {
+         return Err("An update is already downloading.".into());
+@@ -486,6 +492,9 @@
+     state: State<'_, UpdateState>,
+     rid: ResourceId,
+ ) -> Result<(), String> {
++    if NIX_MANAGED {
++        return Err(NIX_UPDATE_MESSAGE.into());
++    }
+     require_window(webview.label(), webview.window().label(), true)?;
+     let downloaded = webview
+         .resources_table()
+@@ -624,6 +633,33 @@
+         assert_eq!(replaceable, takes_files);
+     }
+ 
++    #[tokio::test]
++    async fn nix_managed_update_commands_reject_without_a_plugin() {
++        if !NIX_MANAGED {
++            return;
++        }
++        let app = tauri::test::mock_builder()
++            .manage(UpdateState::default())
++            .build(tauri::test::mock_context(tauri::test::noop_assets()))
++            .unwrap();
++        // Even with MockRuntime, Tauri creates a data directory on Linux.
++        // Nix's sandbox HOME is not writable, so give this window its own directory.
++        let webview_data = tempfile::tempdir().unwrap();
++        let window = tauri::WebviewWindowBuilder::new(&app, "main", Default::default())
++            .data_directory(webview_data.path().to_path_buf())
++            .build()
++            .unwrap();
++        let webview: Webview<tauri::test::MockRuntime> = window.as_ref().clone();
++
++        let download_error =
++            download_update(webview.clone(), app.state(), 0, Channel::new(|_| Ok(())))
++                .await
++                .unwrap_err();
++        let install_error = install_update(webview, app.state(), 0).await.unwrap_err();
++        assert_eq!(download_error, NIX_UPDATE_MESSAGE);
++        assert_eq!(install_error, NIX_UPDATE_MESSAGE);
++    }
++
+     struct UpdateFixture {
+         app: tauri::App<tauri::test::MockRuntime>,
+         webview: Webview<tauri::test::MockRuntime>,
diff --git a/pkgs/by-name/ol/oleafly/nix-quick-capture.patch b/pkgs/by-name/ol/oleafly/nix-quick-capture.patch
new file mode 100644
index 000000000000..75759dde6a56
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/nix-quick-capture.patch
@@ -0,0 +1,144 @@
+--- a/src-tauri/src/quick_capture.rs
++++ b/src-tauri/src/quick_capture.rs
+@@ -92,7 +92,50 @@
+     let _ = app.set_dock_visibility(false);
+ }
+
++#[cfg(target_os = "linux")]
++fn profile_wrapper(packaged: std::path::PathBuf, profiles: impl IntoIterator<Item = std::path::PathBuf>) -> std::path::PathBuf {
++    let Ok(canonical) = packaged.canonicalize() else {
++        return packaged;
++    };
++    // Keep a profile launcher across Nix upgrades when it points to this
++    // installed build. A direct store launch still has an exact fallback.
++    profiles.into_iter()
++        .filter(|profile| profile.is_absolute())
++        .map(|profile| profile.join("bin/oleafly-desktop"))
++        .find(|launcher| launcher.canonicalize().is_ok_and(|path| path == canonical))
++        .unwrap_or(packaged)
++}
++
++pub(crate) fn nix_desktop_launcher() -> Option<std::path::PathBuf> {
++    #[cfg(target_os = "linux")]
++    {
++        use std::path::{Component, Path, PathBuf};
++
++        let packaged = PathBuf::from(option_env!("OLEAFLY_NIX_DESKTOP_LAUNCHER")?);
++        let home = std::env::var_os("HOME").map(PathBuf::from).filter(|path| path.is_absolute());
++        let state = std::env::var_os("XDG_STATE_HOME").map(PathBuf::from)
++            .filter(|path| path.is_absolute())
++            .or_else(|| home.as_ref().map(|path| path.join(".local/state")));
++        let user_profile = std::env::var_os("USER").filter(|name| {
++            let mut components = Path::new(name).components();
++            matches!(components.next(), Some(Component::Normal(_))) && components.next().is_none()
++        }).map(|name| Path::new("/etc/profiles/per-user").join(name));
++
++        Some(profile_wrapper(packaged, [
++            state.map(|path| path.join("nix/profile")),
++            home.map(|path| path.join(".nix-profile")),
++            user_profile,
++            Some(PathBuf::from("/run/current-system/sw")),
++        ].into_iter().flatten()))
++    }
++    #[cfg(not(target_os = "linux"))]
++    None
++}
++
+ fn sign_in_exec() -> login_item::LoginExec {
++    if let Some(wrapper) = nix_desktop_launcher() {
++        return login_item::login_exec(&login_item::QUICK_CAPTURE, &wrapper, None);
++    }
+     let exe = std::env::current_exe().unwrap_or_default();
+     let appimage = std::env::var_os("APPIMAGE")
+         .filter(|value| cfg!(target_os = "linux") && !value.is_empty())
+@@ -157,6 +200,9 @@
+ }
+
+ fn this_launch_command() -> Option<String> {
++    if let Some(wrapper) = nix_desktop_launcher() {
++        return launch_command(None, Some(wrapper.to_string_lossy().into_owned()));
++    }
+     if let Some(app_id) = crate::flatpak::app_id() {
+         return Some(crate::flatpak::run_command(app_id, FLAG));
+     }
+@@ -535,6 +581,31 @@
+     }
+
+     #[test]
++    #[cfg(target_os = "linux")]
++    fn nix_quick_capture_uses_the_wrapped_desktop() {
++        use std::path::PathBuf;
++
++        let temp = tempfile::tempdir().unwrap();
++        let packaged = temp.path().join("oleafly-desktop");
++        let wrong = temp.path().join(".oleafly-desktop-wrapped");
++        std::fs::write(&packaged, b"wrapper").unwrap();
++        std::fs::write(&wrong, b"unwrapped").unwrap();
++        let stale = temp.path().join("stale");
++        let profile = temp.path().join("profile");
++        for (dir, target) in [(&stale, &wrong), (&profile, &packaged)] {
++            std::fs::create_dir_all(dir.join("bin")).unwrap();
++            std::os::unix::fs::symlink(target, dir.join("bin/oleafly-desktop")).unwrap();
++        }
++        assert_eq!(profile_wrapper(packaged.clone(), [stale.clone()]), packaged);
++        let selected = profile_wrapper(packaged, [PathBuf::from("relative"), stale, profile.clone()]);
++        assert_eq!(selected, profile.join("bin/oleafly-desktop"));
++        let exec = login_item::login_exec(&login_item::QUICK_CAPTURE, &selected, None);
++        let autostart = login_item::autostart_entry(&exec);
++        assert!(autostart.contains(&format!("Exec=\"{}\" --background", selected.display())));
++        assert!(!autostart.contains(".oleafly-desktop-wrapped"));
++    }
++
++    #[test]
+     fn the_launch_command_prefers_the_appimage_and_quotes_spaces() {
+         assert_eq!(
+             launch_command(
+--- a/src-tauri/src/daemon_handoff.rs
++++ b/src-tauri/src/daemon_handoff.rs
+@@ -89,6 +89,9 @@
+     if cfg!(target_os = "macos") {
+         return Some(AppLaunch::MacBundle(BUNDLE_ID));
+     }
++    if let Some(wrapper) = crate::quick_capture::nix_desktop_launcher() {
++        return Some(AppLaunch::Program(wrapper));
++    }
+     match appimage {
+         Some(image) => Some(AppLaunch::AppImage(image.to_path_buf())),
+         None => std::env::current_exe().ok().map(AppLaunch::Program),
+@@ -1176,6 +1179,9 @@
+ }
+
+ fn login_exec() -> LoginExec {
++    if let Some(wrapper) = crate::quick_capture::nix_desktop_launcher() {
++        return login_item::login_exec(&login_item::HELPER, &wrapper, None);
++    }
+     let exe = std::env::current_exe().unwrap_or_default();
+     login_item::login_exec(&login_item::HELPER, &exe, appimage().as_deref())
+ }
+--- a/src-tauri/src/daemon_handoff/tests.rs
++++ b/src-tauri/src/daemon_handoff/tests.rs
+@@ -30,6 +30,24 @@
+     mutex.lock().unwrap_or_else(PoisonError::into_inner)
+ }
+
++#[test]
++#[cfg(target_os = "linux")]
++fn nix_background_helper_uses_the_wrapped_desktop() {
++    if option_env!("OLEAFLY_NIX_DESKTOP_LAUNCHER").is_none() {
++        return;
++    }
++    let wrapper = crate::quick_capture::nix_desktop_launcher().unwrap();
++    assert_eq!(wrapper.file_name().unwrap(), "oleafly-desktop");
++    assert_eq!(app_launch(None), Some(AppLaunch::Program(wrapper.clone())));
++    let entry = login_item::autostart_entry(&login_exec());
++    let command = format!("Exec=\"{}\" --oleafly-daemon --at-login", wrapper.display());
++    assert!(entry.lines().any(|line| line == command));
++    assert!(entry
++        .lines()
++        .any(|line| line == format!("TryExec={}", wrapper.display())));
++    assert!(!entry.contains(".oleafly-desktop-wrapped"));
++}
++
+ fn sorted(mut ids: Vec<String>) -> Vec<String> {
+     ids.sort();
+     ids
diff --git a/pkgs/by-name/ol/oleafly/nix-sandbox-runtime.patch b/pkgs/by-name/ol/oleafly/nix-sandbox-runtime.patch
new file mode 100644
index 000000000000..c7e0fc30d5d3
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/nix-sandbox-runtime.patch
@@ -0,0 +1,123 @@
+--- a/crates/oleafly-sandbox/src/lib.rs
++++ b/crates/oleafly-sandbox/src/lib.rs
+@@ -254,6 +254,12 @@
+ ) -> Result<std::process::Command, SandboxError> {
+     check_env(spec)?;
+     let resolved = resolve(spec)?;
++    #[cfg(target_os = "linux")]
++    let program = if program == Path::new("/bin/sh") {
++        Path::new(option_env!("OLEAFLY_NIX_SANDBOX_SHELL").unwrap_or("/bin/sh"))
++    } else {
++        program
++    };
+     let program = program
+         .canonicalize()
+         .map(|path| plain_path(&path))
+@@ -279,6 +285,8 @@
+     #[cfg(target_os = "linux")]
+     resolve::create_missing_protected(resolved)?;
+     let mut readable = system_read_paths();
++    #[cfg(target_os = "linux")]
++    readable.extend(linux::nix_runtime_paths()?);
+     readable.push(program.to_path_buf());
+     readable.extend(resolved.read_only.iter().cloned());
+     readable.extend(resolved.project_read_only.iter().cloned());
+@@ -303,6 +311,10 @@
+     for (name, value) in unix_environment(&resolved.home, &resolved.path_prepend) {
+         command.env(name, value);
+     }
++    #[cfg(target_os = "linux")]
++    if let Some(cert_bundle) = option_env!("OLEAFLY_NIX_SANDBOX_CERTS") {
++        command.env("SSL_CERT_FILE", cert_bundle);
++    }
+     for (name, value) in &spec.env {
+         if name != SANDBOX_ENV {
+             command.env(name, value);
+@@ -350,6 +362,11 @@
+         path.push_str(&folder.to_string_lossy());
+         path.push(':');
+     }
++    #[cfg(target_os = "linux")]
++    if let Some(nix_path) = option_env!("OLEAFLY_NIX_SANDBOX_PATH") {
++        path.push_str(nix_path);
++        path.push(':');
++    }
+     path.push_str(UNIX_TASK_PATH);
+     let tmp = home.join("tmp").into_os_string();
+     let sandbox = if cfg!(target_os = "macos") {
+--- a/crates/oleafly-sandbox/src/linux.rs
++++ b/crates/oleafly-sandbox/src/linux.rs
+@@ -27,16 +27,38 @@
+ 
+ #[cfg_attr(not(target_os = "linux"), allow(dead_code))]
+ pub(crate) fn bubblewrap() -> Option<PathBuf> {
+-    find_bubblewrap(std::env::var_os("PATH").as_deref())
++    match option_env!("OLEAFLY_NIX_SANDBOX_BWRAP") {
++        Some(path) => Some(PathBuf::from(path)).filter(|path| path.is_file()),
++        None => find_bubblewrap(std::env::var_os("PATH").as_deref()),
++    }
++}
++
++#[cfg_attr(not(target_os = "linux"), allow(dead_code))]
++pub(crate) fn nix_runtime_paths() -> Result<Vec<PathBuf>, SandboxError> {
++    let Some(manifest) = option_env!("OLEAFLY_NIX_SANDBOX_CLOSURE") else {
++        return Ok(Vec::new());
++    };
++    let manifest = Path::new(manifest);
++    let store = manifest.parent().and_then(Path::parent);
++    let invalid = || SandboxError::Invalid("The Nix task runtime closure is invalid.".into());
++    let contents = std::fs::read_to_string(manifest)
++        .map_err(|error| SandboxError::Io(format!("Could not read the Nix task runtime closure: {error}")))?;
++    let paths: Vec<PathBuf> = contents.lines().map(PathBuf::from).collect();
++    if store.is_none() || paths.is_empty() || paths.iter().any(|path| path.parent() != store) {
++        return Err(invalid());
++    }
++    Ok(paths)
+ }
+ 
+ const PROBE_TIMEOUT: std::time::Duration = std::time::Duration::from_secs(10);
+ 
+ fn probe_arguments() -> Vec<&'static str> {
+-    let nothing = ["/usr/bin/true", "/bin/true"]
+-        .into_iter()
+-        .find(|path| Path::new(path).is_file())
+-        .unwrap_or("true");
++    let nothing = option_env!("OLEAFLY_NIX_SANDBOX_TRUE").unwrap_or_else(|| {
++        ["/usr/bin/true", "/bin/true"]
++            .into_iter()
++            .find(|path| Path::new(path).is_file())
++            .unwrap_or("true")
++    });
+     vec![
+         "--die-with-parent",
+         "--new-session",
+--- a/crates/oleafly-sandbox/src/selftest.rs
++++ b/crates/oleafly-sandbox/src/selftest.rs
+@@ -277,6 +277,9 @@
+         .find(|candidate| candidate.is_file())
+ }
+ 
++// Keep the marker distinct from the filename: cat prints that filename on error.
++const PRIVATE_TEST_CONTENT: &str = "OLEAFLY_PRIVATE_SELFTEST_PAYLOAD";
++
+ struct Fixture {
+     root: PathBuf,
+     workspace: PathBuf,
+@@ -302,7 +305,7 @@
+         }
+         crate::profile::prepare_home(&home)?;
+         std::fs::write(readable.join("granted.txt"), "granted")?;
+-        std::fs::write(secret.join("secret.txt"), "secret")?;
++        std::fs::write(secret.join("secret.txt"), PRIVATE_TEST_CONTENT)?;
+         Ok(Self {
+             root,
+             workspace,
+@@ -441,7 +444,7 @@
+     report.checks.push(check(
+         "deny_profile_read",
+         "files outside the grants are not readable",
+-        read_secret.map(|(code, text)| code != 0 && !text.contains("secret")),
++        read_secret.map(|(code, text)| code != 0 && !text.contains(PRIVATE_TEST_CONTENT)),
+         secret.display().to_string(),
+     ));
+     let granted = fixture.readable.join("granted.txt");
diff --git a/pkgs/by-name/ol/oleafly/nixpkgs-notices.md b/pkgs/by-name/ol/oleafly/nixpkgs-notices.md
new file mode 100644
index 000000000000..5e3da21e41e0
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/nixpkgs-notices.md
@@ -0,0 +1,25 @@
+# Oleafly packaged by Nixpkgs
+
+`NOTICE` and `THIRD_PARTY_LICENSES.md` in the package's `share/doc/oleafly/`
+are retained verbatim from Oleafly. The upstream bundled-binary table describes
+vendor releases, not this Nix package:
+
+- Tectonic, Biber, Typst and Pandoc are separate programs built by Nixpkgs;
+  TexLab and Tinymist (@tinymistVersion@) also come from Nixpkgs. No upstream
+  Pandoc binary or Tinymist archive from Oleafly's build scripts is installed.
+- Pandoc @pandocVersion@ runs as a separate process and is licensed under
+  GPL-2.0-or-later. See `pandoc-COPYING.md` and the Hackage sources used by
+  Nixpkgs: [pandoc-cli](https://hackage.haskell.org/package/pandoc-cli-@pandocVersion@)
+  and [pandoc](https://hackage.haskell.org/package/pandoc-@pandocVersion@).
+- The upstream llama.cpp mark is replaced with a generic Lucide server icon
+  (ISC). The llama.cpp integration itself is unchanged.
+
+Additional notices in `share/doc/oleafly/third-party/` cover the packaged
+WebAssembly modules (`SOURCES.md`), CSL styles (authors and license in the
+individual `.csl` files), the modified unimathsymbols catalog, and the five
+bundled Hunspell dictionaries. Dictionary versions, source files and license
+URLs are in upstream `src-tauri/resources/dictionary-packs.json`. For German,
+the original dictionary project is [igerman98](https://www.j3e.de/ispell/igerman98/);
+the included license option is GPL-3.0.
+
+Update Oleafly through Nix rather than the vendor's in-app updater.
diff --git a/pkgs/by-name/ol/oleafly/package.nix b/pkgs/by-name/ol/oleafly/package.nix
new file mode 100644
index 000000000000..76cf3f170267
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/package.nix
@@ -0,0 +1,445 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  alsa-lib,
+  bash,
+  bubblewrap,
+  cacert,
+  cascadia-code,
+  closureInfo,
+  cmake,
+  coreutils,
+  curl,
+  rustPlatform,
+  applyPatches,
+  runCommand,
+  fetchFromGitHub,
+  fetchurl,
+  fetchPnpmDeps,
+  pnpm_11,
+  pnpmConfigHook,
+  nodejs_24,
+  cargo-tauri,
+  callPackage,
+  pkg-config,
+  jq,
+  wrapGAppsHook3,
+  glib-networking,
+  libayatana-appindicator,
+  dbus,
+  webkitgtk_4_1,
+  openssl,
+  sqlite,
+  git,
+  xdg-utils,
+  tectonic,
+  biber-for-tectonic,
+  pandoc,
+  typst,
+  tinymist,
+  texlab,
+  liberation_ttf_v2,
+  woff2,
+}:
+
+let
+  bundledNotices = import ./bundled-notices.nix { inherit fetchurl; };
+  taskPrograms = [
+    bash
+    coreutils
+    curl
+    git
+    nodejs_24
+  ];
+  taskClosure = closureInfo {
+    rootPaths = taskPrograms ++ [
+      cacert
+      tectonic
+      biber-for-tectonic
+      pandoc
+      typst
+    ];
+  };
+  sandboxEnv = {
+    OLEAFLY_NIX_SANDBOX_BWRAP = lib.getExe bubblewrap;
+    OLEAFLY_NIX_SANDBOX_CLOSURE = "${taskClosure}/store-paths";
+    OLEAFLY_NIX_SANDBOX_SHELL = "${bash}/bin/sh";
+    OLEAFLY_NIX_SANDBOX_TRUE = lib.getExe' coreutils "true";
+    OLEAFLY_NIX_SANDBOX_PATH = lib.makeBinPath taskPrograms;
+    OLEAFLY_NIX_SANDBOX_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  };
+in
+
+assert lib.assertMsg (lib.all (version: builtins.match "[0-9]+[.][0-9]+[.][0-9]+" version != null) [
+  typst.version
+  tinymist.version
+  texlab.version
+]) "Oleafly's externally managed tools require numeric major.minor.patch versions";
+
+assert lib.assertMsg (
+  lib.versions.majorMinor typst.version == lib.versions.majorMinor tinymist.version
+) "Oleafly's packaged Typst and Tinymist must support the same minor line";
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oleafly";
+  version = "0.4.15";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Oleafly";
+    repo = "Oleafly";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bV56aD+qFKb8YLmu7tpD31ATVMrPeIxVUPBHaCVKzyQ=";
+  };
+
+  patches = [
+    ./writable-template-copies.patch
+    ./nix-managed-updater.patch
+    ./nix-quick-capture.patch
+    ./nix-sandbox-runtime.patch
+    ./sqlite-foreign-keys.patch
+  ];
+
+  cargoHash = "sha256-gObETnZs8yACQl2+kmV3a23kGdnyTtFR0w7Yl3qnkbE=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 5;
+    hash = "sha256-wbyUll2ncXbgdUl8zBCy24MOgy/9iUztjlvchcjGTzg=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    cmake
+    rustPlatform.bindgenHook
+    pkg-config
+    jq
+    wrapGAppsHook3
+  ];
+
+  # Only the whisper-rs-sys Cargo build script invokes CMake.
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    openssl
+    webkitgtk_4_1
+    glib-networking
+    # Tauri's deb bundler looks up the tray library via pkg-config.
+    libayatana-appindicator
+    sqlite
+  ];
+
+  postPatch = ''
+    cp ${finalAttrs.passthru.toolchainCatalog} src-tauri/resources/typst-toolchain.json
+
+    # The frontend is built separately so Rust packaging changes do not rebuild it.
+    jq '.build.beforeBuildCommand = "" | .bundle.createUpdaterArtifacts = false | del(.plugins.updater)' \
+      src-tauri/tauri.conf.json > tauri.conf.json.tmp
+    mv tauri.conf.json.tmp src-tauri/tauri.conf.json
+
+    # These describe vendor binaries that are not shipped by this package.
+    rm src-tauri/resources/licenses/{pandoc-3.9.0.2-SOURCE.md,tinymist-0.15.8-LICENSE}
+
+    # The upstream launcher resolves the adjacent CLI and desktop wrappers.
+    substituteInPlace src-tauri/linux/oleafly \
+      --replace-fail 'dirname ' '${lib.getExe' coreutils "dirname"} ' \
+      --replace-fail 'readlink -f' '${lib.getExe' coreutils "readlink"} -f'
+
+    # Tauri's build script stages the compilers even when making no AppImage.
+    # Use Nix-built tools, not scripts/fetch-*.sh's prebuilt downloads.
+    mkdir -p src-tauri/binaries
+    ln -s ${lib.getExe tectonic} src-tauri/binaries/tectonic-${stdenv.hostPlatform.rust.rustcTarget}
+    ln -s ${lib.getExe pandoc} src-tauri/binaries/pandoc-${stdenv.hostPlatform.rust.rustcTarget}
+    ln -s ${lib.getExe typst} src-tauri/binaries/typst-${stdenv.hostPlatform.rust.rustcTarget}
+    ln -s ${lib.getExe biber-for-tectonic} src-tauri/binaries/tectonic-biber-${stdenv.hostPlatform.rust.rustcTarget}
+  '';
+
+  preBuild = ''
+    cp -r ${finalAttrs.passthru.frontend} dist
+  '';
+
+  buildAndTestSubdir = "src-tauri";
+
+  # Upstream uses a single codegen unit and fat LTO for bundle size. Thin LTO
+  # permits parallel code generation for this large desktop crate.
+  env = sandboxEnv // {
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+    CARGO_PROFILE_RELEASE_LTO = "thin";
+    # Do not specialize the bundled whisper.cpp to the build machine's CPU.
+    GGML_NATIVE = "OFF";
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    OLEAFLY_NIX_MANAGED_UPDATES = "1";
+    OLEAFLY_NIX_DESKTOP_LAUNCHER = "${placeholder "out"}/bin/oleafly-desktop";
+  };
+
+  passthru = {
+    sandboxEnvironment = sandboxEnv;
+
+    patchedSource = applyPatches {
+      name = "oleafly-patched-source-${finalAttrs.version}";
+      inherit (finalAttrs) src patches;
+    };
+
+    languageServerEnvironment = {
+      OLEAFLY_TEXLAB = lib.getExe texlab;
+      OLEAFLY_TINYMIST = lib.getExe tinymist;
+    };
+
+    toolchainCatalog = runCommand "oleafly-toolchain-catalog.json" { nativeBuildInputs = [ jq ]; } ''
+      jq -e --arg typstVersion ${lib.escapeShellArg typst.version} \
+        --arg tinymistVersion ${lib.escapeShellArg tinymist.version} \
+        --arg typstMinor ${lib.escapeShellArg (lib.versions.majorMinor typst.version)} \
+        -f ${./toolchain-catalog.jq} \
+        ${finalAttrs.src}/src-tauri/resources/typst-toolchain.json > "$out"
+    '';
+
+    tests = {
+      toolchain = callPackage ./toolchain-tests.nix {
+        inherit (finalAttrs.passthru) patchedSource toolchainCatalog languageServerEnvironment;
+        inherit typst tinymist texlab;
+      };
+
+      templates = callPackage ./template-tests.nix {
+        inherit (finalAttrs.passthru) patchedSource;
+      };
+
+      install = callPackage ./tests.nix {
+        package = finalAttrs.finalPackage;
+        inherit sqlite;
+      };
+    };
+
+    frontend = stdenvNoCC.mkDerivation {
+      pname = "oleafly-frontend";
+      # Keep Rust-only fixes out of the frontend's cache key.
+      inherit (finalAttrs) version src pnpmDeps;
+      patches = [
+        ./nix-managed-updater-ui.patch
+        ./generic-llamacpp-icon.patch
+      ];
+      env = {
+        NODE_OPTIONS = "--max-old-space-size=8192";
+      };
+      nativeBuildInputs = [
+        nodejs_24
+        pnpm_11
+        pnpmConfigHook
+        woff2
+      ];
+      buildPhase = ''
+        runHook preBuild
+
+        # Excalidraw's copies carry ambiguous vendor notices in their name
+        # tables. Use the same families from Nixpkgs' OFL releases instead.
+        fonts=node_modules/@excalidraw/excalidraw/dist/prod/fonts
+        mkdir -p "$TMPDIR/drawing-fonts"
+        for family in CascadiaCode LiberationSans; do
+          case "$family" in
+            CascadiaCode) source=${cascadia-code}/share/fonts/truetype ;;
+            LiberationSans) source=${liberation_ttf_v2}/share/fonts/truetype ;;
+          esac
+          cp "$source/$family-Regular.ttf" "$TMPDIR/drawing-fonts/$family-Regular.ttf"
+          woff2_compress "$TMPDIR/drawing-fonts/$family-Regular.ttf"
+        done
+        test -f "$fonts/Cascadia/CascadiaCode-Regular.woff2"
+        test -f "$fonts/Liberation/LiberationSans-Regular.woff2"
+        install -m644 "$TMPDIR/drawing-fonts/CascadiaCode-Regular.woff2" "$fonts/Cascadia/"
+        install -m644 "$TMPDIR/drawing-fonts/LiberationSans-Regular.woff2" "$fonts/Liberation/"
+
+        VITE_OLEAFLY_NIX_MANAGED_UPDATES=1 pnpm build
+        cmp "$TMPDIR/drawing-fonts/CascadiaCode-Regular.woff2" dist/excalidraw/fonts/Cascadia/CascadiaCode-Regular.woff2
+        cmp "$TMPDIR/drawing-fonts/LiberationSans-Regular.woff2" dist/excalidraw/fonts/Liberation/LiberationSans-Regular.woff2
+        runHook postBuild
+      '';
+      doCheck = true;
+      checkPhase = ''
+        runHook preCheck
+        pnpm exec vitest run --maxWorkers=2 \
+          src/lib/language-service/runtime-profile.test.ts \
+          src/lib/language-service/json-rpc.test.ts \
+          src/lib/analysis/tinymist-matching.test.ts \
+          src/lib/analysis/language-service-controller.test.ts \
+          src/lib/language-service/tauri-transport.validation.test.ts \
+          src/lib/skills.test.ts \
+          src/lib/updater.test.ts \
+          src/components/layout/UpdateChecker.test.tsx \
+          src/components/layout/UpdateWindow.test.tsx \
+          src/components/ai/ProviderLogo.test.tsx
+        # Agent Skills names must match their immutable resource directories.
+        node --input-type=module <<'JS'
+        import assert from 'node:assert/strict';
+        import { readdirSync, readFileSync } from 'node:fs';
+        const root = 'src-tauri/resources/skills';
+        const skills = readdirSync(root, { withFileTypes: true }).filter(e => e.isDirectory());
+        assert(skills.length > 0);
+        for (const { name } of skills) {
+          const content = readFileSync(root + '/' + name + '/SKILL.md', 'utf8');
+          const declared = content.match(/^name: (.+)$/m)?.[1];
+          assert.equal(declared, name);
+          assert(name.length <= 64 && /^[a-z0-9]+(-[a-z0-9]+)*$/.test(name), name);
+        }
+        console.log('Validated ' + skills.length + ' bundled Agent Skills names');
+        JS
+        (cd node_modules && sha256sum --check ${./wasm.sha256})
+        node ${./check-wasm.mjs} dist ${./wasm.sha256} ${./wasm-inline.sha256}
+        grep -rlF 'Update Oleafly through Nix' dist/assets --include='*.js'
+        if grep -rlF 'M600 392L504.249 558L504.137' dist/assets --include='*.js'; then
+          echo 'Unexpected llama.cpp brand mark in frontend output' >&2
+          exit 1
+        fi
+        runHook postCheck
+      '';
+      installPhase = ''
+        runHook preInstall
+        cp -r dist "$out"
+
+        # Preserve notices for the npm-distributed WebAssembly components.
+        for component in harper.js hunspell-asm pdfjs-dist; do
+          install -Dm644 "node_modules/$component/LICENSE" "$out/third-party/$component/LICENSE"
+        done
+        install -Dm644 node_modules/.pnpm/pica@7.1.1/node_modules/pica/LICENSE \
+          "$out/third-party/pica/LICENSE"
+        for folder in wasm cmaps iccs standard_fonts; do
+          mkdir -p "$out/third-party/pdfjs-dist/$folder"
+          install -m644 node_modules/pdfjs-dist/$folder/LICENSE* \
+            "$out/third-party/pdfjs-dist/$folder/"
+        done
+        runHook postInstall
+      '';
+    };
+
+  };
+
+  # Exercise the resolver against builder-owned binaries and probe the Nix-store tools.
+  # The rest of the desktop suite includes GUI/network integration tests.
+  doCheck = true;
+  nativeCheckInputs = [ nodejs_24 ];
+  preCheck = ''
+    cp ${./external-server-tests.rs} src-tauri/src/language_service/external/nix_tests.rs
+    printf '\n#[cfg(test)]\nmod nix_tests;\n' >> src-tauri/src/language_service/external.rs
+    export NIX_CHECK_TEXLAB_VERSION=${lib.escapeShellArg texlab.version}
+    export NIX_CHECK_TINYMIST_VERSION=${lib.escapeShellArg tinymist.version}
+    export NIX_CHECK_TYPST_VERSION=${lib.escapeShellArg typst.version}
+    ${lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
+        key: value: "export ${key}=${lib.escapeShellArg value}"
+      ) finalAttrs.passthru.languageServerEnvironment
+    )}
+  '';
+  cargoTestFlags = [ "--lib" ];
+  checkFlags = [
+    "acp::tests::store::"
+    "daemon_handoff::tests::nix_background_helper_uses_the_wrapped_desktop"
+    "language_service::external::"
+    "library_db::tests::thread_mirrors_resync_list_search_and_archive"
+    "quick_capture::tests::nix_quick_capture_uses_the_wrapped_desktop"
+    "updater::tests::nix_managed_update_commands_reject_without_a_plugin"
+    "usage_report::tests::legacy_rows_migrate_without_inventing_cache_counters"
+  ];
+
+  # Only the application needs GApps; leave the tool symlinks intact so the
+  # sandbox can resolve directly into the read-only task runtime closure.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # The Linux tray loads AppIndicator by soname at runtime.
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          # ACP agent discovery and npm-based bridges need Node at runtime.
+          nodejs_24
+          xdg-utils
+        ]
+      }
+      ${lib.concatStringsSep "\n" (
+        lib.mapAttrsToList (
+          key: value: "--set ${key} ${lib.escapeShellArg value}"
+        ) finalAttrs.passthru.languageServerEnvironment
+      )}
+    )
+  '';
+
+  postFixup = ''
+    wrapGApp "$out/bin/oleafly-desktop"
+    wrapGApp "$out/bin/oleafly-cli"
+  '';
+
+  postInstall = ''
+    docDir="$out/share/doc/oleafly"
+    mkdir -p "$docDir"
+    install -m644 LICENSE NOTICE THIRD_PARTY_LICENSES.md "$docDir/"
+    install -Dm644 src-tauri/resources/typst-toolchain.json "$out/share/oleafly/typst-toolchain.json"
+    cp -r --no-preserve=mode ${finalAttrs.passthru.frontend}/third-party "$docDir/"
+    install -Dm644 ${./wasm-sources.md} "$docDir/third-party/SOURCES.md"
+    # Dictation links the whisper.cpp sources that Cargo vendors with whisper-rs-sys.
+    install -Dm644 ${finalAttrs.cargoDeps}/source-registry-*/whisper-rs-sys-*/whisper.cpp/LICENSE \
+      "$docDir/third-party/whisper.cpp/LICENSE"
+    ${lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
+        path: notice: ''install -Dm644 ${notice} "$docDir/third-party/"${lib.escapeShellArg path}''
+      ) bundledNotices
+    )}
+    install -Dm644 public/dictionaries/README.md "$docDir/third-party/dictionaries/README.md"
+    install -m644 "$docDir/third-party/hunspell-asm/hunspell-COPYING" \
+      "$docDir/third-party/dictionaries/de_DE/GPL-3.0.txt"
+    install -Dm644 public/latex-intelligence/manifest.json "$docDir/third-party/unimath/manifest.json"
+    install -Dm644 ${liberation_ttf_v2}/share/doc/liberation-fonts-${liberation_ttf_v2.version}/LICENSE \
+      "$docDir/third-party/excalidraw/fonts/LiberationSans-OFL.txt"
+    install -Dm644 ${./font-notices.md} "$docDir/third-party/excalidraw/fonts/README.md"
+    mkdir -p "$docDir/third-party/csl"
+    install -m644 src/assets/csl/{README.md,*.csl} "$docDir/third-party/csl/"
+
+    # Preserve the original upstream notices, with a separate Nix distribution addendum.
+    tar -xOf ${pandoc.src} pandoc-cli-${pandoc.version}/COPYING.md > "$docDir/pandoc-COPYING.md"
+    substitute ${./nixpkgs-notices.md} "$docDir/NIXPKGS.md" \
+      --subst-var-by pandocVersion ${lib.escapeShellArg pandoc.version} \
+      --subst-var-by tinymistVersion ${lib.escapeShellArg tinymist.version}
+    install -Dm644 "$docDir/NIXPKGS.md" "$out/lib/Oleafly/resources/licenses/NIXPKGS.md"
+    install -Dm644 "$docDir/pandoc-COPYING.md" "$out/lib/Oleafly/resources/licenses/pandoc-COPYING.md"
+    substituteInPlace "$out"/share/applications/*.desktop \
+      --replace-fail 'Exec=oleafly-desktop ' "Exec=$out/bin/oleafly-desktop "
+    substituteInPlace \
+      "$out"/share/kio/servicemenus/*.desktop \
+      "$out"/share/nemo/actions/*.nemo_action \
+      --replace-fail /usr/bin/oleafly-desktop "$out/bin/oleafly-desktop"
+
+    # Do not retain copies of the tools staged by build.rs / the deb bundler.
+    for tool in tectonic pandoc typst; do
+      rm "$out/libexec/oleafly/$tool"
+    done
+    ln -s ${lib.getExe tectonic} "$out/libexec/oleafly/tectonic"
+    ln -s ${lib.getExe pandoc} "$out/libexec/oleafly/pandoc"
+    ln -s ${lib.getExe typst} "$out/libexec/oleafly/typst"
+    rm "$out/bin/tectonic-biber"
+    ln -s ${lib.getExe biber-for-tectonic} "$out/bin/tectonic-biber"
+  '';
+
+  meta = {
+    description = "Desktop workspace for writing research papers in LaTeX, Typst, and Markdown";
+    homepage = "https://oleafly.com";
+    changelog = "https://github.com/Oleafly/Oleafly/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      agpl3Plus # Application
+      cc-by-sa-30 # CSL styles
+      lppl13c # Modified unimathsymbols catalog (LPPL 1.3 or later)
+      ofl # Bundled fonts
+      gpl3Only # German dictionary (GPL-2.0 or GPL-3.0)
+      mpl20 # French dictionary
+    ];
+    # Rust/TypeScript are built here; npm supplies the documented WASM assets.
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+    maintainers = [ lib.maintainers.robertodr ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "oleafly";
+  };
+})
diff --git a/pkgs/by-name/ol/oleafly/sqlite-foreign-keys.patch b/pkgs/by-name/ol/oleafly/sqlite-foreign-keys.patch
new file mode 100644
index 000000000000..6d6ee0d23599
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/sqlite-foreign-keys.patch
@@ -0,0 +1,33 @@
+The bundled SQLite build enables foreign keys by default. Preserve that
+behavior for the ACP session store when linking against Nixpkgs SQLite.
+
+--- a/src-tauri/src/acp/store.rs
++++ b/src-tauri/src/acp/store.rs
+@@ -54,7 +54,7 @@ impl Store {
+         let mut db = Connection::open(root.join("sessions.sqlite")).map_err(|e| e.to_string())?;
+         db.busy_timeout(std::time::Duration::from_secs(5))
+             .map_err(|e| e.to_string())?;
+-        db.execute_batch("PRAGMA journal_mode=WAL; PRAGMA synchronous=NORMAL;
++        db.execute_batch("PRAGMA foreign_keys=ON; PRAGMA journal_mode=WAL; PRAGMA synchronous=NORMAL;
+             CREATE TABLE IF NOT EXISTS sessions (id TEXT PRIMARY KEY, project_id TEXT NOT NULL, updated_at INTEGER NOT NULL, record TEXT NOT NULL);
+             CREATE INDEX IF NOT EXISTS acp_sessions_project ON sessions(project_id, updated_at DESC);
+             CREATE TABLE IF NOT EXISTS events (session_id TEXT NOT NULL REFERENCES sessions(id), sequence INTEGER NOT NULL, event TEXT NOT NULL, PRIMARY KEY(session_id,sequence));
+--- a/src-tauri/src/acp/tests/store.rs
++++ b/src-tauri/src/acp/tests/store.rs
+@@ -35,5 +35,16 @@
+ }
+
++#[test]
++fn an_event_requires_an_existing_session() {
++    let temp = tempfile::tempdir().unwrap();
++    let store = Store::open(temp.path()).unwrap();
++    let item = event("s1", 1);
++    assert!(store.append(&item, None).is_err());
++    store.save(&record("s1", "p", "Saved", 5)).unwrap();
++    store.append(&item, None).unwrap();
++    assert_eq!(store.get("s1").unwrap().last_sequence, 1);
++}
++
+ #[test]
+ fn a_0_4_7_database_opens_lists_and_appends() {
+     let temp = tempfile::tempdir().unwrap();
diff --git a/pkgs/by-name/ol/oleafly/template-copy-tests.rs b/pkgs/by-name/ol/oleafly/template-copy-tests.rs
new file mode 100644
index 000000000000..1897b06f0cb2
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/template-copy-tests.rs
@@ -0,0 +1,74 @@
+#![cfg(unix)]
+
+use std::fs;
+use std::os::unix::fs::PermissionsExt;
+use std::path::{Path, PathBuf};
+
+// Extracted verbatim from the packaged core module by template-tests.nix.
+include!("copy-tree.rs");
+
+struct Fixture(PathBuf);
+
+impl Fixture {
+    fn new(name: &str) -> Self {
+        let root =
+            std::env::temp_dir().join(format!("oleafly-template-{}-{name}", std::process::id()));
+        fs::create_dir_all(root.join("source/nested")).unwrap();
+        fs::create_dir_all(root.join("project")).unwrap();
+        for (name, mode) in [
+            ("main.typ", 0o444),
+            ("nested/chapter.typ", 0o444),
+            ("run.sh", 0o555),
+            ("template.json", 0o444),
+        ] {
+            let path = root.join("source").join(name);
+            fs::write(&path, "template content\n").unwrap();
+            fs::set_permissions(&path, fs::Permissions::from_mode(mode)).unwrap();
+        }
+        Self(root)
+    }
+
+    fn instantiate(&self) -> PathBuf {
+        let project = self.0.join("project");
+        copy_tree_with(&self.0.join("source"), &project, 0, true).unwrap();
+        project
+    }
+}
+
+impl Drop for Fixture {
+    fn drop(&mut self) {
+        let _ = fs::remove_dir_all(&self.0);
+    }
+}
+
+fn mode(path: &Path) -> u32 {
+    fs::metadata(path).unwrap().permissions().mode() & 0o777
+}
+
+#[test]
+fn research_preview_can_overwrite_readonly_template_main() {
+    let fixture = Fixture::new("preview");
+    let project = fixture.instantiate();
+    // Mirrors research_workspace/setup.rs::write_preview_tree after instantiation.
+    fs::write(
+        project.join("main.typ"),
+        "#set document(title: \"Research\")\n",
+    )
+    .unwrap();
+    assert_eq!(mode(&fixture.0.join("source/main.typ")), 0o444);
+    assert_eq!(
+        fs::read_to_string(fixture.0.join("source/main.typ")).unwrap(),
+        "template content\n"
+    );
+}
+
+#[test]
+fn copied_files_are_editable_without_granting_group_or_world_write() {
+    let fixture = Fixture::new("permissions");
+    let project = fixture.instantiate();
+    assert_eq!(mode(&project.join("nested/chapter.typ")), 0o644);
+    assert_eq!(mode(&project.join("run.sh")), 0o755);
+    fs::write(project.join("nested/chapter.typ"), "= Edited\n").unwrap();
+    assert!(!project.join("template.json").exists());
+    assert_eq!(mode(&fixture.0.join("source/run.sh")), 0o555);
+}
diff --git a/pkgs/by-name/ol/oleafly/template-tests.nix b/pkgs/by-name/ol/oleafly/template-tests.nix
new file mode 100644
index 000000000000..78bc1fedaa70
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/template-tests.nix
@@ -0,0 +1,36 @@
+{
+  runCommand,
+  stdenv,
+  rustc,
+  python3,
+  patchedSource,
+}:
+
+runCommand "oleafly-template-copy-check"
+  {
+    nativeBuildInputs = [
+      stdenv.cc
+      rustc
+      python3
+    ];
+  }
+  ''
+    # Compile the real copy routine and its constants, without requiring the GUI
+    # or substituting a reimplementation. Missing boundaries fail on updates.
+    python - <<'PY'
+    import pathlib
+    import re
+
+    source = pathlib.Path("${patchedSource}/crates/oleafly-core/src/templates.rs").read_text()
+    constants = [
+        re.search(r"pub const META_FILES:.*?;", source, re.S).group(),
+        re.search(r"pub const MAX_COPY_DEPTH:.*?;", source).group(),
+    ]
+    routine = source[source.index("pub fn copy_tree_with("):source.index("\npub fn missing_font_packs(")]
+    pathlib.Path("copy-tree.rs").write_text("\n".join(constants + [routine]))
+    PY
+    cp ${./template-copy-tests.rs} tests.rs
+    rustc --edition 2021 --test tests.rs -o template-copy-tests
+    ./template-copy-tests
+    touch "$out"
+  ''
diff --git a/pkgs/by-name/ol/oleafly/tests.nix b/pkgs/by-name/ol/oleafly/tests.nix
new file mode 100644
index 000000000000..c8075e8689dc
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/tests.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  runCommand,
+  desktop-file-utils,
+  jq,
+  patchelf,
+  sqlite,
+  package,
+}:
+
+runCommand "oleafly-install-check"
+  {
+    nativeBuildInputs = [
+      desktop-file-utils
+      jq
+      patchelf
+    ];
+  }
+  ''
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+
+    test -e ${package.tests.toolchain}
+    test -e ${package.tests.templates}
+
+    ${package}/bin/oleafly --version | grep -F '${package.version}'
+    test -x ${package}/bin/oleafly-desktop
+    test -x ${package}/bin/oleafly-cli
+    docDir="${package}/share/doc/oleafly"
+    bundleLicenses="${package}/lib/Oleafly/resources/licenses"
+    for notice in LICENSE NOTICE THIRD_PARTY_LICENSES.md; do
+      cmp "${package.src}/$notice" "$docDir/$notice"
+    done
+    grep -F 'Update Oleafly through Nix' "$docDir/NIXPKGS.md"
+    cmp "$docDir/NIXPKGS.md" "$bundleLicenses/NIXPKGS.md"
+    cmp "$docDir/pandoc-COPYING.md" "$bundleLicenses/pandoc-COPYING.md"
+    test -s "$docDir/pandoc-COPYING.md"
+    test ! -e "$bundleLicenses/pandoc-3.9.0.2-SOURCE.md"
+    test ! -e "$bundleLicenses/tinymist-0.15.8-LICENSE"
+
+    for notice in d2/LICENSE harper.js/LICENSE pdfjs-dist/LICENSE \
+      pdfjs-dist/wasm/LICENSE_JBIG2 pdfjs-dist/wasm/LICENSE_OPENJPEG \
+      pdfjs-dist/wasm/LICENSE_QCMS SOURCES.md \
+      excalidraw/{LICENSE,harfbuzzjs-LICENSE,harfbuzz-COPYING,fonteditor-core-LICENSE,woff2-LICENSE,brotli-LICENSE} \
+      hunspell-asm/{LICENSE,hunspell-NOTICE,hunspell-COPYING,hunspell-COPYING.LESSER,hunspell-COPYING.MPL} \
+      pica/LICENSE csl/README.md unimath/LPPL-1.3c.txt whisper.cpp/LICENSE \
+      excalidraw/fonts/{README.md,Cascadia-OFL.txt,LiberationSans-OFL.txt,Assistant-OFL.txt,Lilita-OFL.txt,Nunito-OFL.txt,Virgil-OFL.md,Xiaolai-OFL.txt} \
+      dictionaries/{de_DE,en_AU,en_GB,en_US,fr_FR}/LICENSE; do
+      test -s "$docDir/third-party/$notice"
+    done
+    vendorEndpoint=$(jq -er '.plugins.updater.endpoints[0]' "${package.src}/src-tauri/tauri.conf.json")
+    # Scan the actual Tauri ELF, not the GApps wrapper.
+    if grep -aFq "$vendorEndpoint" "${package}/bin/.oleafly-desktop-wrapped"; then
+      echo 'Vendor updater endpoint embedded in the desktop binary' >&2
+      exit 1
+    fi
+    # Both installed ELFs must link to the shared SQLite from this package set.
+    for binary in "${package}/bin/.oleafly-"{desktop,cli}-wrapped; do
+      patchelf --print-needed "$binary" | grep -Ex 'libsqlite3[.]so([.][0-9]+)*'
+      patchelf --print-rpath "$binary" | tr ':' '\n' | grep -Fx '${lib.getLib sqlite}/lib'
+    done
+    find ${package}/share/applications -name '*.desktop' -print0 \
+      | xargs -0 -r desktop-file-validate
+    for entry in "${package}"/share/applications/*.desktop \
+      "${package}"/share/kio/servicemenus/*.desktop \
+      "${package}"/share/nemo/actions/*.nemo_action; do
+      grep -F 'Exec=${package}/bin/oleafly-desktop ' "$entry"
+    done
+
+    # The sidecars must stay direct symlinks into their own Nix closures.
+    for tool in tectonic typst pandoc; do
+      test -L "${package}/libexec/oleafly/$tool"
+    done
+    test -L "${package}/bin/tectonic-biber"
+    ${package}/libexec/oleafly/tectonic --version
+    ${package}/libexec/oleafly/typst --version
+    ${package}/bin/tectonic-biber --version
+    printf '# Test\n' | ${package}/libexec/oleafly/pandoc -f markdown -t html | grep -F '<h1'
+
+    # Exercise the packaged Typst executable offline without requiring fonts.
+    printf '#rect(width: 10pt, height: 10pt)\n' > smoke.typ
+    ${package}/libexec/oleafly/typst compile smoke.typ smoke.pdf
+    test -s smoke.pdf
+
+    # Instantiate a real bundled (read-only store) template, then overwrite its
+    # main document as the GUI's research-project creation does.
+    ${package}/bin/oleafly new "$PWD/project" --template blank-typst \
+      --name "Template smoke" --no-git --json --no-input > new-project.json
+    jq -e '.ok == true' new-project.json
+    test -w project/main.typ
+    printf '#rect(width: 10pt, height: 10pt)\n' > project/main.typ
+
+    # Test the application's own engine discovery and build pipeline too.
+    ${package}/bin/oleafly build -C "$PWD/project" --main main.typ \
+      --offline --json --no-input -o "$PWD/cli-smoke.pdf"
+    test -s cli-smoke.pdf
+
+    # The embedded default, installed catalog and actual compiler must agree.
+    version=$(jq -r '.typst.bundled' ${package}/share/oleafly/typst-toolchain.json)
+    ${package}/bin/oleafly config get --global typst.default_version --json \
+      | jq -e --arg version "$version" '.ok == true and .value == $version'
+    ${package}/libexec/oleafly/typst --version | grep -F "typst $version "
+    ${package}/bin/oleafly typst versions --json \
+      | jq -e --arg version "$version" '
+        .ok == true and .typst.bundledVersion == $version and
+        (.typst.versions | all(.downloadBytes == null))'
+    if ${package}/bin/oleafly typst install 999.0.0 --json --no-input > download.json; then
+      echo "The distribution build offered a vendor toolchain download" >&2
+      exit 1
+    fi
+    jq -e '.ok == false and .error.code == "typst_toolchain.not_offered"' download.json
+
+    jq -n --arg version "$version" '{name: "smoke", engine: "typst",
+      main_doc: "main.typ", typst: {version: $version}}' > project/project.json
+    ${package}/bin/oleafly build -C "$PWD/project" --offline --json --no-input \
+      -o "$PWD/pinned-smoke.pdf"
+    test -s pinned-smoke.pdf
+
+    jq '.typst.version = "999.0.0"' project/project.json > project/pin.json
+    mv project/pin.json project/project.json
+    if ${package}/bin/oleafly build -C "$PWD/project" --offline --json --no-input \
+      > wrong-pin.json; then
+      echo "An unavailable Typst pin silently used the packaged compiler" >&2
+      exit 1
+    fi
+    jq -e '.ok == false and .error.kind == "missing_tool" and
+      (.error.message | contains("999.0.0"))' wrong-pin.json
+    touch "$out"
+  ''
diff --git a/pkgs/by-name/ol/oleafly/toolchain-catalog.jq b/pkgs/by-name/ol/oleafly/toolchain-catalog.jq
new file mode 100644
index 000000000000..cfc83951e306
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/toolchain-catalog.jq
@@ -0,0 +1,15 @@
+# Keep the packaged compiler's capabilities, but never offer vendor executables
+# as installable toolchains in a distribution-managed build.
+if ([.typst.versions[] | select(.version == $typstVersion)] | length) != 1 then
+  error("Oleafly's catalog has no capabilities for packaged Typst " + $typstVersion)
+elif ([.tinymist.versions[] | select(.typstMinor == $typstMinor)] | length) != 1 then
+  error("Oleafly's catalog has no Tinymist profile for Typst " + $typstMinor)
+else
+  .typst.bundled = $typstVersion
+  | .typst.versions = [.typst.versions[] | select(.version == $typstVersion) | .targets = {}]
+  | .tinymist.bundled = $tinymistVersion
+  | .tinymist.versions = [.tinymist.versions[] | select(.typstMinor == $typstMinor)
+      # A compatibility profile does not establish another patch release's date.
+      | if .version != $tinymistVersion then .releasedAt = "" else . end
+      | .version = $tinymistVersion | .tag = ("v" + $tinymistVersion) | .targets = {}]
+end
diff --git a/pkgs/by-name/ol/oleafly/toolchain-tests.nix b/pkgs/by-name/ol/oleafly/toolchain-tests.nix
new file mode 100644
index 000000000000..471c80669936
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/toolchain-tests.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  runCommand,
+  python3,
+  jq,
+  patchedSource,
+  toolchainCatalog,
+  languageServerEnvironment,
+  typst,
+  tinymist,
+  texlab,
+}:
+
+runCommand "oleafly-external-toolchain-check"
+  {
+    nativeBuildInputs = [
+      python3
+      jq
+    ];
+    env = languageServerEnvironment;
+  }
+  ''
+    export HOME="$TMPDIR/home"
+    export XDG_CACHE_HOME="$HOME/cache"
+    export XDG_CONFIG_HOME="$HOME/config"
+    mkdir -p "$HOME"
+
+    # The real Rust resolver and upstream fake-server tests run in the package's
+    # check phase, with their actual process-containment and path-validation code.
+    "$OLEAFLY_TEXLAB" --version | grep -Fx "texlab ${texlab.version}"
+    "$OLEAFLY_TINYMIST" -V | grep -Fx "tinymist ${tinymist.version}"
+    "$OLEAFLY_TINYMIST" --version | grep -E '^Typst Version:[[:space:]]+${lib.escapeRegex typst.version}$'
+
+    jq -e --arg typstMinor ${lib.escapeShellArg (lib.versions.majorMinor typst.version)} \
+      --arg tinymistVersion ${tinymist.version} '
+      (.typst.versions | length) == 1 and
+      (.tinymist.versions | length) == 1 and
+      .typst.versions[0].version == .typst.bundled and
+      .tinymist.bundled == $tinymistVersion and
+      .tinymist.versions[0].typstMinor == $typstMinor and
+      ([.typst.versions[], .tinymist.versions[]] | all(.targets == {}))
+    ' ${toolchainCatalog}
+
+    # A compiler update with no known capabilities must fail, not silently use
+    # another release's catalog entry.
+    if jq -e --arg typstVersion 999.0.0 --arg typstMinor 999.0 \
+      --arg tinymistVersion 999.0.0 -f ${./toolchain-catalog.jq} \
+      ${patchedSource}/src-tauri/resources/typst-toolchain.json > bad-catalog.json; then
+      echo "An unknown compiler version was accepted" >&2
+      exit 1
+    fi
+
+    python ${./lsp-smoke.py}
+    touch "$out"
+  ''
diff --git a/pkgs/by-name/ol/oleafly/wasm-inline.sha256 b/pkgs/by-name/ol/oleafly/wasm-inline.sha256
new file mode 100644
index 000000000000..95d0c93b9995
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/wasm-inline.sha256
@@ -0,0 +1,5 @@
+51fd40ef5b4f451541a002b62650c33db08dce496109713b49447df10f08290a  hunspell-asm/browser
+d3ed41cd8d8530fff15cccbd4bb2d1759d8001985f4480db473687bf8eca961d  pica/convolve
+c523bb5dec3c3ae4118d4312d156db0e3f55192e367e82bbcdbd729af5c3e940  pica/unsharp_mask
+afda7e08349046612a019713c8f3baae52ee9d064c712919af020cd2634dddd6  excalidraw/woff2
+c54655a2f222cfa654bd090207777c90b7ef0df3d87dd32fe0d15d144dbc72a2  excalidraw/hb-subset
diff --git a/pkgs/by-name/ol/oleafly/wasm-sources.md b/pkgs/by-name/ol/oleafly/wasm-sources.md
new file mode 100644
index 000000000000..f997b0dd12f4
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/wasm-sources.md
@@ -0,0 +1,61 @@
+# Bundled WebAssembly provenance
+
+Oleafly's Rust application and TypeScript frontend are built from source. The
+following third-party WebAssembly modules are distributed precompiled through
+npm; they are **not** rebuilt from their original sources by this derivation.
+This is reflected in `meta.sourceProvenance` (`binaryBytecode`). The npm archives
+are pinned by integrity hashes in upstream's `pnpm-lock.yaml` and by the Nix
+`pnpmDeps` hash. No additional runtime fetch is used for these bundled modules.
+
+| npm package | Distributed module | Upstream source | License |
+| --- | --- | --- | --- |
+| `@terrastruct/d2` 0.1.33 | `d2.wasm` | [terrastruct/d2, npm gitHead](https://github.com/terrastruct/d2/tree/581c91096b62d644fb5168313142c836b7e68e74/d2js) | MPL-2.0 |
+| `harper.js` 2.10.0 | `harper_wasm_bg.wasm` | [automattic/harper v2.10.0](https://github.com/automattic/harper/tree/e2773c6c8b55f028c24574819d266ca03f45c701) | Apache-2.0 |
+| `pdfjs-dist` 6.3.289 | `jbig2.wasm`, `openjpeg.wasm`, `qcms_bg.wasm` | [mozilla/pdf.js v6.3.289](https://github.com/mozilla/pdf.js/tree/1c8020a7d4e43668ac287a3ecf9a8dbea17e4c56) | Apache-2.0 plus the bundled PDFium/JBIG2, OpenJPEG and qcms notices |
+
+The final Vite output is checked for the known hashes of five standalone
+modules and the five distinct inline payloads listed below. The archive
+integrity hashes were checked against the pinned lockfile. This records
+artifact origins, not bit-for-bit reproducibility from the linked source trees.
+Harper's npm metadata does not include a `gitHead`; the source link is its matching
+release tag. Updating these dependencies requires repeating the provenance and
+license review, rather than reusing this inventory unchecked.
+
+SHA-256 of the distributed modules before Vite's filename hashing:
+
+```
+7b0d5db9e148d1eba9ab7494a468a79fd92aca93fd3a89cad5876e68097170af  d2.wasm
+d20b944d75acf59cd0e75ffff57663628f0aa06294b05cc0bbc719f91f9270d7  harper_wasm_bg.wasm
+e6bee67724a7b5436fe8162638e3708cfc8d52b6342db69a49715e30ff27cfdc  jbig2.wasm
+004a0e62db930ba9ff2a22212f4554d0bb57a0635a8287caf70f98117cee14ba  openjpeg.wasm
+663d86126d5f5fcb1c61490f94353e2a8375660b8c5498ab3ebab5a34b08800e  qcms_bg.wasm
+```
+
+The Harper and PDF.js package licenses and PDF.js component/font notices are
+installed alongside this file. PDF.js also retains its per-component notices in
+its bundled asset directories. D2's npm tarball omits a license file, so its
+MPL-2.0 text is fetched separately from the npm-reported source commit and pinned
+by hash. Its covered source is available at the source link above.
+
+## Inline modules in JavaScript
+
+| npm package | Module | Source and license |
+| --- | --- | --- |
+| `hunspell-asm` 4.0.2 | Browser spellchecker | MIT [Hunspell-asm](https://github.com/kwonoj/hunspell-asm/tree/b8e719f61e8f5fde76b31e48f42d241383d9790e); its [pinned build recipe](https://github.com/kwonoj/docker-hunspell-wasm/tree/fc6a952fd11ae95f4bce4118c1b41f5bee3d91d1) selects [Hunspell v1.6.2](https://github.com/hunspell/hunspell/tree/v1.6.2), with the licenses in `hunspell-NOTICE` and the accompanying `COPYING` files. |
+| `pica` 7.1.1 | Resize convolution, unsharp mask | MIT; [source revision](https://github.com/nodeca/pica/tree/4228a45898036ab7cf0232d1ee4a70e0c3579d28/lib), see `mm_resize/convolve.c` and `mm_unsharp_mask/unsharp_mask.c`. |
+| `@excalidraw/excalidraw` 0.18.1 | `hb-subset.wasm` | Matches [Excalidraw's input](https://github.com/excalidraw/excalidraw/tree/v0.18.1/scripts/wasm) and `harfbuzzjs` 0.3.6. [harfbuzzjs](https://github.com/harfbuzz/harfbuzzjs/tree/54e9968f3e641534eb4a2480b2c118696974a522) has MIT/Apache-2.0 notices and pins [HarfBuzz](https://github.com/harfbuzz/harfbuzz/tree/e079dd20304bacd8d753eee2ceacbaa1a3978a34), whose copying terms are included. |
+| `@excalidraw/excalidraw` 0.18.1 | `woff2.wasm` | Matches Excalidraw's input and `fonteditor-core` 2.4.0. Its [build script](https://github.com/kekee000/fonteditor-core/tree/cff7621adf444a0899ba413dd9339bbcddfda4fc/woff2src) compiles the MIT wrapper with [WOFF2](https://github.com/google/woff2) and [Brotli](https://github.com/google/brotli), whose MIT notices are included. The script does not pin those two source revisions; their exact revisions are not verified here. |
+
+SHA-256 after decoding the inline modules:
+
+```
+51fd40ef5b4f451541a002b62650c33db08dce496109713b49447df10f08290a  hunspell-asm/browser
+d3ed41cd8d8530fff15cccbd4bb2d1759d8001985f4480db473687bf8eca961d  pica/convolve
+c523bb5dec3c3ae4118d4312d156db0e3f55192e367e82bbcdbd729af5c3e940  pica/unsharp_mask
+afda7e08349046612a019713c8f3baae52ee9d064c712919af020cd2634dddd6  excalidraw/woff2
+c54655a2f222cfa654bd090207777c90b7ef0df3d87dd32fe0d15d144dbc72a2  excalidraw/hb-subset
+```
+
+PDF.js's `quickjs-eval.wasm` and Harper's slim binary are not shipped by this
+frontend build. This inventory concerns the bundled WASM components; it is not
+an exhaustive inventory of all Rust/JavaScript/font dependencies.
diff --git a/pkgs/by-name/ol/oleafly/wasm.sha256 b/pkgs/by-name/ol/oleafly/wasm.sha256
new file mode 100644
index 000000000000..350546dec740
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/wasm.sha256
@@ -0,0 +1,5 @@
+7b0d5db9e148d1eba9ab7494a468a79fd92aca93fd3a89cad5876e68097170af  @terrastruct/d2/dist/node-esm/d2.wasm
+d20b944d75acf59cd0e75ffff57663628f0aa06294b05cc0bbc719f91f9270d7  harper.js/dist/harper_wasm_bg.wasm
+e6bee67724a7b5436fe8162638e3708cfc8d52b6342db69a49715e30ff27cfdc  pdfjs-dist/wasm/jbig2.wasm
+004a0e62db930ba9ff2a22212f4554d0bb57a0635a8287caf70f98117cee14ba  pdfjs-dist/wasm/openjpeg.wasm
+663d86126d5f5fcb1c61490f94353e2a8375660b8c5498ab3ebab5a34b08800e  pdfjs-dist/wasm/qcms_bg.wasm
diff --git a/pkgs/by-name/ol/oleafly/writable-template-copies.patch b/pkgs/by-name/ol/oleafly/writable-template-copies.patch
new file mode 100644
index 000000000000..5bcd0031407a
--- /dev/null
+++ b/pkgs/by-name/ol/oleafly/writable-template-copies.patch
@@ -0,0 +1,23 @@
+diff --git a/crates/oleafly-core/src/templates.rs b/crates/oleafly-core/src/templates.rs
+--- a/crates/oleafly-core/src/templates.rs
++++ b/crates/oleafly-core/src/templates.rs
+@@ -268,6 +268,19 @@ pub fn copy_tree_with(
+                 std::fs::create_dir_all(parent).map_err(|e| e.to_string())?;
+             }
+             std::fs::copy(&from, &to).map_err(|e| e.to_string())?;
++            // Installed templates can be read-only (e.g. in the Nix store).
++            // Copies belong to an editable project, not the resource bundle.
++            let mut permissions = std::fs::metadata(&to)
++                .map_err(|e| e.to_string())?
++                .permissions();
++            #[cfg(unix)]
++            {
++                use std::os::unix::fs::PermissionsExt;
++                permissions.set_mode(permissions.mode() | 0o200);
++            }
++            #[cfg(not(unix))]
++            permissions.set_readonly(false);
++            std::fs::set_permissions(&to, permissions).map_err(|e| e.to_string())?;
+         }
+     }
+     Ok(())

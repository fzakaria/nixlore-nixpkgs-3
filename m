From: "Gabriel Matozo" <gabriel@matozo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] workflow: Add workflow to auto-update flake.nix after PR merge
Date: Sun, 20 Dec 2026 13:43:59 +0000
Message-ID: <605067.patch.51964966b7d1@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/51964966b7d1cec9ad2dcbf7dc1139b1994a5976
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134359.UApOss3oukDym_JD-reAyqUV6GzF6fdOJ0pAmgLes_Y@z>

---
 .github/workflows/auto-update-flake.yml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 .github/workflows/auto-update-flake.yml

diff --git a/.github/workflows/auto-update-flake.yml b/.github/workflows/auto-update-flake.yml
new file mode 100644
index 000000000000..89323ae395e1
--- /dev/null
+++ b/.github/workflows/auto-update-flake.yml
@@ -0,0 +1,18 @@
+name: Atualiza flake.nix após merge PR
+on:
+  pull_request:
+    types: [merged]
+jobs:
+  update:
+    if: github.event.action == 'merged' && github.event.pull_request.title == 'gronx: 0.4.4 -> 0.4.5'
+    runs-on: ubuntu-latest
+    steps:
+      - uses: actions/checkout@v4
+      - name: Atualiza flake.nix
+        run: |
+          sed -i 's/sha256-"[^"]*"/sha256-"5gqvvSZ4TI5lcodXy2wYAFeTPUCmQosh7vrw2dmOMvs"/' flake.nix
+          git add flake.nix
+          git commit -m "flake.nix: auto-update após PR gronx 0.4.5"
+          git push origin add-gronx
+      - name: Notifica sucesso
+        run: echo "flake.nix atualizado com sucesso!"

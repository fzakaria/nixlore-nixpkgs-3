From: "Gabriel Matozo" <gabriel@matozo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] remove: auto-update workflow not appropriate for nixpkgs PR
Date: Sun, 20 Dec 2026 13:44:00 +0000
Message-ID: <605067.patch.2d19765db891@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/2d19765db891a481fdef9a559db9897965568ba6
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/auto-update-flake.yml | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 .github/workflows/auto-update-flake.yml

diff --git a/.github/workflows/auto-update-flake.yml b/.github/workflows/auto-update-flake.yml
deleted file mode 100644
index 89323ae395e1..000000000000
--- a/.github/workflows/auto-update-flake.yml
+++ /dev/null
@@ -1,18 +0,0 @@
-name: Atualiza flake.nix após merge PR
-on:
-  pull_request:
-    types: [merged]
-jobs:
-  update:
-    if: github.event.action == 'merged' && github.event.pull_request.title == 'gronx: 0.4.4 -> 0.4.5'
-    runs-on: ubuntu-latest
-    steps:
-      - uses: actions/checkout@v4
-      - name: Atualiza flake.nix
-        run: |
-          sed -i 's/sha256-"[^"]*"/sha256-"5gqvvSZ4TI5lcodXy2wYAFeTPUCmQosh7vrw2dmOMvs"/' flake.nix
-          git add flake.nix
-          git commit -m "flake.nix: auto-update após PR gronx 0.4.5"
-          git push origin add-gronx
-      - name: Notifica sucesso
-        run: echo "flake.nix atualizado com sucesso!"

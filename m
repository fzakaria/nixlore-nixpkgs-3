From: "Gabriel Matozo" <gabriel@matozo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] remove: auto-update workflow not appropriate for nixpkgs PR
Date: Sun, 20 Dec 2026 13:44:00 +0000
Message-ID: <605067.patch.cc2287e330f0@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/cc2287e330f0651d874fd2b38f2bf5946a23693e
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134400.LnlOkPBf-Rpd5qgw903DZ4o7t_t161YvprkgwVdbTvs@z>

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

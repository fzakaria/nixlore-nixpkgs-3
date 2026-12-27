From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oterm: fix race when generating shell completions
Date: Sun, 27 Dec 2026 22:29:50 +0000
Message-ID: <608250.patch.643b08ebd034@nixpkgs.nixlore.dev>
In-Reply-To: <608250@nixpkgs.nixlore.dev>
References: <608250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608250/commits/643b08ebd034f15a9abf2c3f6db9778193d052b2
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 6559ca5c4560..430a6b15d487 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -82,6 +82,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # The completions are generated in parallel and race to create oterm's
+    # config.json, so create it beforehand
+    $out/bin/oterm --version
+
     installShellCompletion --cmd oterm \
       --bash <(_OTERM_COMPLETE=source_bash $out/bin/oterm) \
       --fish <(_OTERM_COMPLETE=source_fish $out/bin/oterm) \

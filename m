From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/52] oterm: fix race when generating shell completions
Date: Sun, 04 Oct 2026 18:44:19 +0000
Message-ID: <570239.patch.04af95d82f45@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/04af95d82f459282891383f2797055b974355af4
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 6559ca5c4560..6f94c19f9876 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -82,6 +82,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # The completions are generated in parallel and race to create config.json,
+    # so create it beforehand
+    $out/bin/oterm --version
+
     installShellCompletion --cmd oterm \
       --bash <(_OTERM_COMPLETE=source_bash $out/bin/oterm) \
       --fish <(_OTERM_COMPLETE=source_fish $out/bin/oterm) \

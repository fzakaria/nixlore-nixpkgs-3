From: "Joe" <55846624+rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode: remove unused option
Date: Sat, 16 May 2020 17:17:25 +0000
Message-ID: <87961.patch.8396a9f8283a@nixpkgs.nixlore.dev>
In-Reply-To: <87961@nixpkgs.nixlore.dev>
References: <87961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87961/commits/8396a9f8283aea7cb7dbeb72328437ad55b57506
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option "--skip-getting-started" no longer exists in vscode and causes files in "$@" to not be opened.
Message from stdout: "Warning: 'skip-getting-started' is not in the list of known options, but still passed to Electron/Chromium."
"--skip-getting-started" being removed: https://github.com/microsoft/vscode/commit/6a8b201c8aff79ae04d69038e815500a04f06401

(cherry picked from commit f1e6d96a7831c7c9ea8243ea6d632ac604bbfe3a)
---
 pkgs/applications/editors/vscode/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index a573c518b5d6..7d5c313a912c 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -78,8 +78,6 @@ in
         mkdir -p $out/lib/vscode $out/bin
         cp -r ./* $out/lib/vscode
 
-        substituteInPlace $out/lib/vscode/bin/${executableName} --replace '"$CLI" "$@"' '"$CLI" "--skip-getting-started" "$@"'
-
         ln -s $out/lib/vscode/bin/${executableName} $out/bin
 
         mkdir -p $out/share/applications

From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] reef: enable version check
Date: Thu, 31 Dec 2026 11:24:28 +0000
Message-ID: <609787.patch.60974cb10481@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/60974cb104812f57472da1d411d00c6a095424ce
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112428.b0XU_aPxO15lgpRYErnXC5DnY2iVDrTHiLUkaC0ZvvQ@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I746f638e62723bcc8f5106202833ae716a6a6964
---
 pkgs/by-name/re/reef/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
index 446cbd5102ac..800edbd7e836 100644
--- a/pkgs/by-name/re/reef/package.nix
+++ b/pkgs/by-name/re/reef/package.nix
@@ -24,9 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 fish/conf.d/reef.fish -t $out/share/fish/vendor_conf.d/
   '';
 
-  nativeCheckInputs = [ versionCheckHook ];
   doCheck = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

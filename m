From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] dogedns: fix missing man page
Date: Wed, 30 Dec 2026 13:22:35 +0000
Message-ID: <609424.patch.8a6ad242adc4@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/8a6ad242adc47a0c422a260f7e61662324c910d5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132235.iO3lgTl6GYg7hhoXam_to5XxNSF97iWnRkKAW88dRLU@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/do/dogedns/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dogedns/package.nix b/pkgs/by-name/do/dogedns/package.nix
index 99f53b0c586e..6ba6c1fb7223 100644
--- a/pkgs/by-name/do/dogedns/package.nix
+++ b/pkgs/by-name/do/dogedns/package.nix
@@ -46,9 +46,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
 
+  postBuild = ''
+    pandoc --standalone -f markdown -t man man/doge.1.md > man/doge.1
+  '';
+
   postInstall = ''
     installShellCompletion completions/doge.{bash,fish,zsh}
-    installManPage ./target/man/*.1
+    installManPage man/doge.1
   '';
 
   meta = {

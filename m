From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] step-ca: use --replace-fail
Date: Wed, 23 Dec 2026 11:36:26 +0000
Message-ID: <606371.patch.981da59f00fc@nixpkgs.nixlore.dev>
In-Reply-To: <606371@nixpkgs.nixlore.dev>
References: <606371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606371/commits/981da59f00fc6f13b4aae26dc59b853573c8cf8a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-ca/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
index 8beffb6cda41..e336eeb03557 100644
--- a/pkgs/by-name/st/step-ca/package.nix
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
   buildInputs = lib.optionals (hsmSupport && stdenv.hostPlatform.isLinux) [ pcsclite ];
   postPatch = ''
     substituteInPlace authority/http_client_test.go --replace-fail 't.Run("SystemCertPool", func(t *testing.T) {' 't.Skip("SystemCertPool", func(t *testing.T) {'
-    substituteInPlace systemd/step-ca.service --replace "/bin/kill" "${coreutils}/bin/kill"
+    substituteInPlace systemd/step-ca.service --replace-fail "/bin/kill" "${coreutils}/bin/kill"
   '';
 
   preBuild = ''

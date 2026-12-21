From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fleetctl: enable structuredAttrs, add mfairley as maintainer
Date: Mon, 21 Dec 2026 00:56:46 +0000
Message-ID: <605289.patch.e74283894e6a@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/e74283894e6a20381e0935a990628ef0b1fa667b
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005646.zyUPBIzkoTscelt0Q8epXHv7HVbnbk7z4UUlEYgjZFw@z>

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/fl/fleetctl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
index e518e12f8047..2ffbd07afa80 100644
--- a/pkgs/by-name/fl/fleetctl/package.nix
+++ b/pkgs/by-name/fl/fleetctl/package.nix
@@ -10,6 +10,8 @@
 buildGoModule (finalAttrs: {
   pname = "fleetctl";
 
+  __structuredAttrs = true;
+
   inherit (fleet) version src vendorHash;
 
   subPackages = [
@@ -40,6 +42,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       lesuisse
+      mfairley
     ];
     mainProgram = "fleetctl";
   };

From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pq-doctor: enable structuredAttrs
Date: Fri, 18 Dec 2026 16:20:35 +0000
Message-ID: <604279.patch.b3066cfd1feb@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/b3066cfd1febe79b88bdc1d34ce1658ab5e02bca
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162035.JhlEUmjyEGiVvonFEybChH21NzL20-bw7WNv5zqh56E@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index 6e034a0d855d..f6d8be2eb410 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -24,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-VTfQfN/b21tKTBOwqfFIlRv26tugAGjpB3uHNfyrFu0=";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     pkg-config

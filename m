From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsv: set __structuredAttrs, strictDeps
Date: Mon, 14 Dec 2026 23:34:59 +0000
Message-ID: <602565.patch.33ce504457bc@nixpkgs.nixlore.dev>
In-Reply-To: <602565@nixpkgs.nixlore.dev>
References: <602565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602565/commits/33ce504457bcd039ae17409920312e15307224b2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214233459.DNxcMyxUBx61R4aEjtsI7XRM_NsLzQMaFLEBqBuwKIc@z>

---
 pkgs/by-name/li/libsv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libsv/package.nix b/pkgs/by-name/li/libsv/package.nix
index 7b9c53c91038..27a14cc85ed2 100644
--- a/pkgs/by-name/li/libsv/package.nix
+++ b/pkgs/by-name/li/libsv/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libsv";
   version = "1.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "uael";
     repo = "sv";

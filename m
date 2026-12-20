From: "Gabriel Matozo" <gabrielmatozoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] gronx: enable __structuredAttrs and drop unreachable maintainer email
Date: Sun, 20 Dec 2026 13:43:53 +0000
Message-ID: <605067.patch.f2ba5ab4f38a@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/f2ba5ab4f38ab7dc76f1b1283a024daf9f4f04c0
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134353.2QBmLkfmkAXVACIvVGbtbewTU9__14Zj94dM6FND31k@z>

---
 maintainers/maintainer-list.nix   | 1 -
 pkgs/by-name/gr/gronx/package.nix | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 30bbcf630825..edd3c8e8b61b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10403,7 +10403,6 @@
     name = "Gabriel Maguire";
   };
   GabrielMatozo = {
-    email = "gabrielmatozo@users.noreply.github.com";
     github = "GabrielMatozo";
     githubId = 69991354;
     name = "Gabriel Matozo";
diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 3ae4520c2268..45e3432407fb 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -9,6 +9,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gronx";
   version = "0.4.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "GabrielMatozo";
     repo = "gronx";

From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] bitwarden-directory-connector: enable __structuredAttrs
Date: Tue, 29 Dec 2026 09:56:36 +0000
Message-ID: <608865.patch.751df07be2ae@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/751df07be2ae1fd744efaaea77c6f3dc85ff31b4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095636.Wpj1v1tfDkd_SHli2JbMr6nzUeQpDFDT5fYy5FAcq2E@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/bi/bitwarden-directory-connector/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 6f93d186f11b..548e09b3a36d 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -29,6 +29,8 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-45hQxQHkMPlVa4FkR9USpuL3ShQXcHvuZ3OVo6i9DyA=";
   };
 
+  __structuredAttrs = true;
+
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail '"preinstall": "npm run sub:init",' "" \

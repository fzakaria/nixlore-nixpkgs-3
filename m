From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] lasuite-meet: don't check Python metadata
Date: Sat, 12 Dec 2026 15:20:06 +0000
Message-ID: <601400.patch.ecdfd1b9d8a5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/ecdfd1b9d8a57ea9b6d130dbbcf8c08a6343f060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152006.OGOE9SqU--qxUdNiONYM_ih2v7117ItStcMTQapAAu8@z>

---
 pkgs/by-name/la/lasuite-meet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index c96570a82117..b54610c42227 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -137,6 +137,9 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       ln -sv ${finalAttrs.passthru.mail}/ $out/${python.sitePackages}/core/templates/mail
     '';
 
+  # pname is `lasuite-meet`, pyproject.toml is just `meet`
+  dontCheckPythonMetadata = true;
+
   passthru = {
     inherit mail frontend;
     addons = {

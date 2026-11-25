From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dnscrypt-proxy: enable local networking on darwin
Date: Wed, 25 Nov 2026 23:34:11 +0000
Message-ID: <593341.patch.089f4da74104@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/089f4da741043bffab73506784edbfa13ce26eaa
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 1780296cc4db..10cc06358706 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "dnscrypt-proxy";
   version = "2.1.22";
 
+  __darwinAllowLocalNetworking = true;
+
   vendorHash = null;
 
   src = fetchFromGitHub {

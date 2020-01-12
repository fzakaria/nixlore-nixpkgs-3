From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add comments (code review)
Date: Sun, 12 Jan 2020 00:34:13 +0000
Message-ID: <77542.patch.5b5b1b798b06@nixpkgs.nixlore.dev>
In-Reply-To: <77542@nixpkgs.nixlore.dev>
References: <77542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77542/commits/5b5b1b798b069b8d053dfd004cfd03ff52fe318a
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 2ef1fba4a452..14fce178c48d 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -162,6 +162,10 @@ in {
   mkl = super.mkl.override { enableStatic = true; };
   nix = super.nix.override { withAWS = false; };
   openssl = (super.openssl_1_1.override { static = true; }).overrideAttrs (o: {
+    # OpenSSL doesn't like the `--enable-static` / `--disable-shared` flags.
+    # Instead, there's a specific `no-shared` configure flag.
+    # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
+    # for a comprehensive list.
     configureFlags = (removeUnknownConfigureFlags o.configureFlags) ++ [
       "no-shared"
     ];

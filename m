From: "Hamish Mackenzie" <Hamish.Mackenzie@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.EmailSender: Fix for macOS
Date: Mon, 06 Jan 2020 23:12:35 +0000
Message-ID: <77147.patch.940c46a9246f@nixpkgs.nixlore.dev>
In-Reply-To: <77147@nixpkgs.nixlore.dev>
References: <77147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77147/commits/940c46a9246f6cd14675f2bd8e817d4cee2d24c4
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use shortenPerlShebang to avoid the limit macOS puts on the length of
shebang.
---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 94ef32249981..982dfd44d671 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6102,9 +6102,13 @@ let
     };
     buildInputs = [ CaptureTiny ];
     propagatedBuildInputs = [ EmailAbstract EmailAddress MooXTypesMooseLike SubExporter Throwable TryTiny ];
+    nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
     postPatch = ''
       patchShebangs --build util
     '';
+    preCheck = stdenv.lib.optionalString stdenv.isDarwin ''
+      shortenPerlShebang util/sendmail
+    '';
     meta = {
       homepage = https://github.com/rjbs/Email-Sender;
       description = "A library for sending email";

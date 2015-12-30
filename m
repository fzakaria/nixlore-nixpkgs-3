From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] override newaliases and mailq with symlinks ref https://github.com/NixOS/nixpkgs/issues/12017
Date: Wed, 30 Dec 2015 10:55:47 +0000
Message-ID: <12033.patch.57b34727558a@nixpkgs.nixlore.dev>
In-Reply-To: <12033@nixpkgs.nixlore.dev>
References: <12033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12033/commits/57b34727558a1dfd25cb99a754693b2be339ed2f
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/postfix/3.0.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/mail/postfix/3.0.nix b/pkgs/servers/mail/postfix/3.0.nix
index 93f419bc7f68..425383c60f1d 100644
--- a/pkgs/servers/mail/postfix/3.0.nix
+++ b/pkgs/servers/mail/postfix/3.0.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation rec {
       --prefix PATH ":" ${coreutils}/bin:${findutils}/bin:${gnugrep}/bin
     wrapProgram $out/libexec/postfix/postfix-script \
       --prefix PATH ":" ${coreutils}/bin:${findutils}/bin:${gnugrep}/bin:${gawk}/bin:${gnused}/bin
+    ln -fs $out/bin/sendmail $out/bin/mailq
+    ln -fs $out/bin/sendmail $out/bin/newaliases
   '';
 
   meta = {

From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Place stumpish from stumpwm's contrib in bin/
Date: Thu, 02 Jan 2014 17:00:55 +0000
Message-ID: <1451.patch.2b45e5444c08@nixpkgs.nixlore.dev>
In-Reply-To: <1451@nixpkgs.nixlore.dev>
References: <1451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1451/commits/2b45e5444c081aaae60e89ced0edf523eddd6c3b
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stumpish is a handy CLI RPC client for stumpwm (e.g. it can be used to
send code from Emacs to stumpwm for evaluation).
---
 pkgs/development/lisp-modules/stumpwm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/lisp-modules/stumpwm/default.nix b/pkgs/development/lisp-modules/stumpwm/default.nix
index f6ef41dda1da..58d2976d57e8 100644
--- a/pkgs/development/lisp-modules/stumpwm/default.nix
+++ b/pkgs/development/lisp-modules/stumpwm/default.nix
@@ -27,6 +27,8 @@ buildLispPackage rec {
       if [ "$NIX_LISP" = "sbcl" ]; then
         wrapProgram "$out"/bin/stumpwm --set SBCL_HOME "${clwrapper.lisp}/lib/sbcl"
       fi;
+
+      mv $out/lib/common-lisp/stumpwm/contrib/stumpish $out/bin/stumpish
     '';
     postInstall = ''false'';
   };

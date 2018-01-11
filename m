From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] afew: don't set SETUPTOOLS_SCM_PRETEND_VERSION anymore
Date: Thu, 11 Jan 2018 23:30:51 +0000
Message-ID: <33758.patch.6fea9810c215@nixpkgs.nixlore.dev>
In-Reply-To: <33758@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758/commits/6fea9810c2157d0b08f065c9ff4e516e1106fde6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we fetch from pypi, with version info properly set, so this shouldn't be
an issue.
---
 pkgs/applications/networking/mailreaders/afew/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/afew/default.nix b/pkgs/applications/networking/mailreaders/afew/default.nix
index 2f89a796d522..4752d2de645a 100644
--- a/pkgs/applications/networking/mailreaders/afew/default.nix
+++ b/pkgs/applications/networking/mailreaders/afew/default.nix
@@ -15,8 +15,6 @@ pythonPackages.buildPythonApplication rec {
     pythonPackages.notmuch chardet
   ] ++ stdenv.lib.optional (!pythonPackages.isPy3k) subprocess32;
 
-  SETUPTOOLS_SCM_PRETEND_VERSION = "${version}";
-
   postInstall = ''
     wrapProgram $out/bin/afew \
       --prefix LD_LIBRARY_PATH : ${notmuch}/lib

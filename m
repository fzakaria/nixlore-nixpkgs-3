From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Mon, 18 Nov 2013 21:06:56 +0000
Message-ID: <759.c28737942@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-28737942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm almost sure that this way. Maybe do the same for libreOffice, to be sure, as you will need to rebuild it anyway.

``` diff
diff --git a/pkgs/desktops/kde-4.10/kdelibs/kdelibs.nix b/pkgs/desktops/kde-4.10/kdelibs/kdelibs.nix
index 4386317..69c6f90 100644
--- a/pkgs/desktops/kde-4.10/kdelibs/kdelibs.nix
+++ b/pkgs/desktops/kde-4.10/kdelibs/kdelibs.nix
@@ -28,6 +28,8 @@ kde {

   # cmake fails to find acl.h because of C++-style comment

+  dontStrip = true;
+
   cmakeFlags = [
     "-DDOCBOOKXML_CURRENTDTD_DIR=${docbook_xml_dtd_42}/xml/dtd/docbook"
     "-DDOCBOOKXSL_DIR=${docbook_xsl}/xml/xsl/docbook"
```

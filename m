From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Sat, 01 Oct 2016 15:29:05 +0000
Message-ID: <15785.c250918250@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#issuecomment-250918250
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

javascript/css must be compiled with nodejs. Fortunately this is already done in the release tarball.
So you just have to switch the source:

``` patch
diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index b87d86a..067c48d 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -53,8 +53,8 @@ python3Packages.buildPythonApplication rec {
   name = "fava-${version}";

   src = fetchurl {
-    url = "https://github.com/aumayr/fava/archive/v${version}.tar.gz";
-    sha256 = "0jj4prv9f8h4zzynw006gvlg5m7ccwhrgrgdlklncpvb1rkarzjc";
+    url = "https://github.com/aumayr/fava/releases/download/v${version}/beancount-fava-${version}.tar.gz";
+    sha256 = "1a5ws0amy2wf9vh4rxk9vn8822zfyizfprhrlnndwfps6mxd63np";
   };

   propagatedBuildInputs = with python3Packages;
```

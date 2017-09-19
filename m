From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcstool: init at 0.1.31
Date: Tue, 19 Sep 2017 09:28:16 +0000
Message-ID: <29533.rc139640823@nixpkgs.nixlore.dev>
In-Reply-To: <29533.rc139639664@nixpkgs.nixlore.dev>
References: <29533@nixpkgs.nixlore.dev> <29533.rc139639664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29533#discussion_r139640823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, python35Packages }:
> +
> +  python35Packages.buildPythonApplication rec {
> +    name = "vcstool";
> +    version = "0.1.31";
> +    #no tests
> +    doCheck = false;

Then it could look like this:

```diff
diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
index 65ce3334b8..f03db562ab 100644
--- a/pkgs/development/tools/vcstool/default.nix
+++ b/pkgs/development/tools/vcstool/default.nix
@@ -1,21 +1,35 @@
-{ stdenv, fetchurl, python35Packages }:
-
-  python35Packages.buildPythonApplication rec {
-    name = "vcstool";
-    version = "0.1.31";
-    #no tests
-    doCheck = false;
-
-    propagatedBuildInputs = with python35Packages; [ pyyaml ];
-    src = fetchurl {
-        url = "mirror://pypi/v/vcstool/${name}-${version}.tar.gz";
-        sha256 = "0n2zkvy2km9ky9lljf1mq5nqyqi5qqzfy2a6sgkjg2grvsk7abxc";
-    };
-
-    meta = with stdenv.lib; {
-        description = "Provides a command line tool to invoke vcs commands on multiple repositories";
-        homepage = "https://github.com/dirk-thomas/vcstool";
-        license = licenses.asl20;
-        maintainer = with maintainers; [ sivteck ];
-    };
+{ stdenv, fetchFromGitHub, python3Packages, makeWrapper, git }:
+
+with python3Packages;
+
+buildPythonApplication rec {
+  name = "vcstool-${version}";
+  version = "0.1.31";
+
+  src = fetchFromGitHub {
+    owner = "dirk-thomas";
+    repo = "vcstool";
+    rev = version;
+    sha256 = "0xs77frwx1kvxks57nfw90vimhiaw61dl4kyhwbmcwnjs81xzb66";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ pyyaml git ];
+
+  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ git ]}"];
+
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    # requires pydocstyle, which is not packaged yet
+    rm test/test_flake8.py
+    py.test test
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Provides a command line tool to invoke vcs commands on multiple repositories";
+    homepage = https://github.com/dirk-thomas/vcstool;
+    license = licenses.asl20;
+    maintainer = with maintainers; [ sivteck ];
+  };
 }
```

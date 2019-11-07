From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.sclack: init at unstable-2019-07-15
Date: Thu, 07 Nov 2019 19:22:58 +0000
Message-ID: <72994.patch.37ea52f2469e@nixpkgs.nixlore.dev>
In-Reply-To: <72994@nixpkgs.nixlore.dev>
References: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994/commits/37ea52f2469e79cb8b1427aef09953a5f68174ee
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sclack/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/sclack/default.nix

diff --git a/pkgs/development/python-modules/sclack/default.nix b/pkgs/development/python-modules/sclack/default.nix
new file mode 100644
index 000000000000..f12718f5365b
--- /dev/null
+++ b/pkgs/development/python-modules/sclack/default.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, fetchFromGitHub
+, pythonOlder
+, pythonPackages
+, buildPythonPackage
+, writeTextFile
+, libcaca
+}:
+buildPythonPackage rec {
+  pname = "sclack";
+  version = "unstable-2019-07-15";
+  disabled = pythonOlder "3.4";
+
+  src = fetchFromGitHub {
+    owner = "haskellcamargo";
+    repo = "sclack";
+    rev = "4825249f9706ded585ac0d42ac7d86262fa14fd7";
+    sha256 = "1dc3s3jn2ig55d8955fnjyppjkaw92mrzwpkv2hd0r8v1mffavi6";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    libcaca
+    pyperclip
+    requests
+    slackclient
+    urwid
+    urwid_readline
+  ];
+
+  patchPhase = ''
+    substituteInPlace app.py --replace "'./config.json'" "'$out/bin/config.json'"
+    substituteInPlace setup.py --replace  "'asyncio'," ' '
+  '';
+
+  postInstall = ''
+    mv $out/bin/app.py $out/bin/sclack
+    cp config.json $out/bin/
+  '';
+
+
+  meta = with stdenv.lib; {
+    description = "The best CLI client for Slack, because everything is terrible!";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    homepage = https://github.com/haskellcamargo/sclack/;
+    maintainers = with maintainers; [ evanjs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6d406907ac6..dfe0af1d751e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20545,6 +20545,8 @@ in
       '' + (drv.postInstall or "");
     });
 
+  sclack = with python3Packages; toPythonApplication sclack;
+
   slack = callPackage ../applications/networking/instant-messengers/slack { };
 
   slack-cli = callPackage ../tools/networking/slack-cli { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 546737b444fd..9cf887027d8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1537,6 +1537,8 @@ in {
   sanic-auth = callPackage ../development/python-modules/sanic-auth { };
 
   sapi-python-client = callPackage ../development/python-modules/sapi-python-client { };
+  
+  sclack = callPackage ../development/python-modules/sclack { };
 
   seekpath = callPackage ../development/python-modules/seekpath { };
 

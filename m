From: "Treemo" <treemo@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] theharvester: init at 2.7.1
Date: Wed, 07 Feb 2018 17:30:02 +0000
Message-ID: <34704.patch.670e3cebb873@nixpkgs.nixlore.dev>
In-Reply-To: <34704@nixpkgs.nixlore.dev>
References: <34704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34704/commits/670e3cebb873b2c9b797967f6b1fec1e6a1e3e59
X-GitHub-Login: treemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                          |  1 +
 pkgs/tools/security/theharvester/default.nix | 42 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/security/theharvester/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index b5c9cf94b9bd..58558f10ef6f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -699,6 +699,7 @@
   tomberek = "Thomas Bereknyei <tomberek@gmail.com>";
   tomsmeets = "Tom Smeets <tom@tsmeets.nl>";
   travisbhartwell = "Travis B. Hartwell <nafai@travishartwell.net>";
+  treemo = "Matthieu Chevrier <matthieu.chevrier@treemo.fr>";
   trevorj = "Trevor Joynson <nix@trevor.joynson.io>";
   trino = "Hubert Mühlhans <muehlhans.hubert@ekodia.de>";
   tstrobel = "Thomas Strobel <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>";
diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
new file mode 100644
index 000000000000..754ce1171b64
--- /dev/null
+++ b/pkgs/tools/security/theharvester/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, makeWrapper, python27Packages, fetchFromGitHub, python2 }:
+
+stdenv.mkDerivation rec {
+  pname = "theHarvester";
+  version = "2.7.1";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "laramies";
+    repo = "${pname}";
+    rev = "25553762d2d93a39083593adb08a34d5f5142c60";
+    sha256 = "0gnm598y6paz0knwvdv1cx0w6ngdbbpzkdark3q5vs66yajv24w4";
+  };
+
+  # add dependencies
+  propagatedBuildInputs = [
+    makeWrapper
+    python27Packages.requests
+  ];
+
+  installPhase = ''
+    # create dirs
+    mkdir -p $out/share/${pname}
+    mkdir -p $out/bin
+
+    # move project code
+    mv * $out/share/${pname}/
+
+    # make project runnable
+    chmod +x $out/share/${pname}/theHarvester.py
+    cp -a $out/share/${pname}/theHarvester.py $out/bin
+    wrapProgram "$out/bin/theHarvester.py" --prefix PYTHONPATH : $out/share/${pname}:$PYTHONPATH
+  '';
+
+  meta = with stdenv.lib; {
+    description = "E-mails, subdomains and names Harvester - OSINT";
+    homepage = "https://github.com/laramies/theHarvester";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ treemo ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 908d1a8f7bbd..f336214b7053 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4858,6 +4858,8 @@ with pkgs;
 
   thc-hydra = callPackage ../tools/security/thc-hydra { };
 
+  theharvester = callPackage ../tools/security/theharvester { };
+
   thefuck = python3Packages.callPackage ../tools/misc/thefuck { };
 
   thin-provisioning-tools = callPackage ../tools/misc/thin-provisioning-tools {  };

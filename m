From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] networkd-notify: init at 2017-01-02
Date: Mon, 02 Jan 2017 19:16:32 +0000
Message-ID: <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
In-Reply-To: <21593@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593/commits/cb09e184923782e69de0bc3cb3ddc060f12f8706
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/networdk-notify/default.nix          | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/networdk-notify/default.nix

diff --git a/pkgs/applications/misc/networdk-notify/default.nix b/pkgs/applications/misc/networdk-notify/default.nix
new file mode 100644
index 000000000000..1acb7f15f5dc
--- /dev/null
+++ b/pkgs/applications/misc/networdk-notify/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, pythonPackages, fetchFromGitHub }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "networkd-notify-unstable-2016-05-17";
+  version = "690b848b8baf8a8254d8402a7e2d5168285f38f7";
+
+  src = fetchFromGitHub {
+    owner = "wavexx";
+    repo = "networkd-notify";
+    rev = version;
+    sha256 = "006d8qmmk0jg0a3fbl2q934wmmhx9n7c156i34i9zgzapdhhacq6";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ dbus-python ];
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+    install -D -m755 networkd-notify $out/bin/networkd-notify
+  '';
+
+  meta = with stdenv.lib; {
+    description = "desktop notification integration for networkd";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb5c9f055e26..f8397a44d39a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2973,6 +2973,8 @@ in
 
   netselect = callPackage ../tools/networking/netselect { };
 
+  networkd-notify = callPackage ../applications/misc/networdk-notify { };
+
   # stripped down, needed by steam
   networkmanager098 = callPackage ../tools/networking/network-manager/0.9.8 { };
 

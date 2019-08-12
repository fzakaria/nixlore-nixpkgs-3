From: "ornx" <ornx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 18:56:41 +0000
Message-ID: <66534.patch.13821cb1c717@nixpkgs.nixlore.dev>
In-Reply-To: <66534@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534/commits/13821cb1c7176bea2a3c105c277300388ca1418e
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/rivalcfg/default.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/misc/rivalcfg/default.nix

diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
new file mode 100644
index 000000000000..d669f8ba6913
--- /dev/null
+++ b/pkgs/misc/rivalcfg/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, python3Packages }:
+
+with python3Packages; buildPythonPackage rec {
+  pname = "rivalcfg";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "flozz";
+    repo = "rivalcfg";
+    rev = "v${version}";
+    sha256 = "1xfaxc2qhbgi46m8ihhcgk9xfgkrvaqk0fhfav13378cihhdwwpn";
+  };
+
+  propagatedBuildInputs = [ hidapi ];
+
+  checkInputs = [ pytest ];
+  checkPhase = "pytest";
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    substitute $src/rivalcfg/data/99-steelseries-rival.rules $out/etc/udev/rules.d/99-steelseries-rival.rules --replace MODE=\"0666\" "MODE=\"0664\", GROUP=\"users\""
+  '';
+
+  meta = with lib; {
+    description = "Small CLI utility program that allows you to configure SteelSeries Rival gaming mice";
+    homepage = "https://github.com/flozz/rivalcfg";
+    license     = licenses.wtfpl;
+    maintainers = with maintainers; [ ornxka ];
+  };
+}
\ No newline at end of file

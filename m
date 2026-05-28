From: "Darks1de" <git@darks1de.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autorecon: init at 0-unstable-2025-11-16
Date: Thu, 28 May 2026 21:23:22 +0000
Message-ID: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
In-Reply-To: <525356@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356/commits/67a3cf69fd0228436c48a5b54689ffacd915a77c
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autorecon/package.nix | 99 +++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/au/autorecon/package.nix

diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
new file mode 100644
index 000000000000..eb940783acac
--- /dev/null
+++ b/pkgs/by-name/au/autorecon/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  dnsrecon,
+  enum4linux-ng,
+  whatweb,
+  nikto,
+  nbtscan,
+  onesixtyone,
+  seclists,
+  curl,
+  smbmap,
+  sslscan,
+  redis,
+  smbclient-ng,
+  net-snmp,
+  feroxbuster,
+  nfs-utils,
+  openldap,
+  dig,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "autorecon";
+  version = "0-unstable-2025-11-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AutoRecon";
+    repo = "AutoRecon";
+    rev = "e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6";
+    hash = "sha256-xSRfsfLRYt7jS5Jpp6fz5/Kj2DiNI3hgUbUI9w3AHkw=";
+  };
+
+  postPatch = ''
+    substituteInPlace autorecon/global.toml autorecon/config.toml \
+      --replace-fail "/usr/share/seclists" "${seclists}/share/wordlists/seclists"
+
+    substituteInPlace autorecon/default-plugins/*.py \
+      --replace-quiet "/usr/share/seclists" "${seclists}/share/wordlists/seclists"
+  '';
+
+  pythonRelaxDeps = [
+    "impacket"
+    "psutil"
+  ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    unidecode
+    colorama
+    impacket
+    platformdirs
+    psutil
+    requests
+    toml
+  ];
+
+  propagatedBuildInputs = [
+    net-snmp
+    smbclient-ng
+    redis
+    sslscan
+    smbmap
+    curl
+    seclists
+    onesixtyone
+    nbtscan
+    nikto
+    whatweb
+    enum4linux-ng
+    dnsrecon
+    feroxbuster
+    nfs-utils
+    openldap
+    dig
+    # the following optional deps are not packaged in nix
+    # oscanner
+    # oracle-scanner
+    # svwar
+    # tnscmd10g
+  ];
+
+  __structuredAttrs = true;
+
+  pythonImportsCheck = [ "autorecon" ];
+
+  meta = {
+    description = "Multi-threaded network reconnaissance tool which performs automated enumeration of services";
+    license = lib.licenses.gpl3Only;
+    homepage = "https://github.com/AutoRecon/AutoRecon";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      Darks1de42
+    ];
+    mainProgram = "autorecon";
+  };
+})

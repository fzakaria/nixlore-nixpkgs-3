From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: fix GHSA-xjqv-pjjv-q6xg
Date: Thu, 24 Dec 2026 02:04:07 +0000
Message-ID: <606743.patch.bbf32b4fce70@nixpkgs.nixlore.dev>
In-Reply-To: <606743@nixpkgs.nixlore.dev>
References: <606743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606743/commits/bbf32b4fce70323743b5f64afbed73b83f926df1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch has to be adapted for CherryPy. It also handles html_login
that was removed in 5.2.0.

Not-cherry-picked-because: upstream patch doesn't apply cleanly; needs code logic adjustments.
---
 .../sa/sabnzbd/GHSA-xjqv-pjjv-q6xg.patch      | 30 +++++++++++++++++++
 pkgs/by-name/sa/sabnzbd/package.nix           |  3 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sa/sabnzbd/GHSA-xjqv-pjjv-q6xg.patch

diff --git a/pkgs/by-name/sa/sabnzbd/GHSA-xjqv-pjjv-q6xg.patch b/pkgs/by-name/sa/sabnzbd/GHSA-xjqv-pjjv-q6xg.patch
new file mode 100644
index 000000000000..ba82a8fb2144
--- /dev/null
+++ b/pkgs/by-name/sa/sabnzbd/GHSA-xjqv-pjjv-q6xg.patch
@@ -0,0 +1,30 @@
+GHSA-xjqv-pjjv-q6xg: Check the hostname when local clients bypass login
+
+Upstream: https://github.com/sabnzbd/sabnzbd/commit/d3c7434aebb7585b5639d5573326b4da4e8bc93a
+login_bypassed: https://github.com/sabnzbd/sabnzbd/commit/b192a7eca4ff648fd552ead51e8316b1854053f5
+
+--- a/sabnzbd/interface.py
++++ b/sabnzbd/interface.py
+@@ -243,13 +243,20 @@
+     return is_allowed
+
+
++def login_bypassed():
++    if not cfg.username() or not cfg.password():
++        return True
++
++    return cfg.html_login() and cfg.inet_exposure() == 5 and check_access(access_type=6)
++
++
+ def check_hostname():
+     """Check if hostname is allowed, to mitigate DNS-rebinding attack.
+     Similar to CVE-2019-5702, we need to add protection even
+     if only allowed to be accessed via localhost.
+     """
+-    # If login is enabled, no API-key can be deducted
+-    if cfg.username() and cfg.password():
++    # Only skip hostname validation when this client must log in.
++    if not login_bypassed():
+         return True
+
+     # Don't allow requests without Host
diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index e2d161b049d0..2d4e688f66c8 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -125,6 +125,9 @@ stdenv.mkDerivation rec {
       hash = "sha256-DlvMrZPg/+qOCfT1GwQbTE5q02yVLqyTZkLjThknTAo=";
     })
     ./GHSA-c5x2-896f-g5g8-wizard.patch
+    # Backport of https://github.com/NixOS/nixpkgs/pull/606592
+    # https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-xjqv-pjjv-q6xg
+    ./GHSA-xjqv-pjjv-q6xg.patch
   ];
 
   nativeBuildInputs = [ makeWrapper ];

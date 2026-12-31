From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] qt5.qtbase: fix certificate check for IPv6 addresses
Date: Thu, 31 Dec 2026 17:41:12 +0000
Message-ID: <609911.patch.e20e0402abbe@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911/commits/e20e0402abbe55b776ed0e9c9dac44efbc3920bc
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231174112.IKg_gPY5tikpPlHnn73bhqzEVh9dInLBtQ5N2H7GkuU@z>

When connecting to an IPv6 address, QSslSocket accepted a certificate
from a trusted CA whose common name is not a valid host name, for example
"Some Company" or another IPv6 address.

The patch was supplied with the report by Mohammed al-Ramadany and is not
upstream yet. This was submitted to linux-distros and to a few others
distros.

OpenBSD ports applied the same fix as reference:
https://cvsweb.openbsd.org/ports/x11/qt5/qtbase/patches/patch-src_network_ssl_qsslsocket_cpp?rev=1.6

Assisted-by: claude:opus (based on the information disclosed in the reporter email)
---
 .../libraries/qt-5/5.15/default.nix           |  3 +++
 ...13-qtbase-fix-ipv6-certificate-check.patch | 24 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0013-qtbase-fix-ipv6-certificate-check.patch

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 506527dd2c80..7397ac158ba9 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -52,6 +52,9 @@ let
         url = "https://salsa.debian.org/qt-kde-team/qt/qtbase/-/raw/6910758e1141f8ea65a8f2359ac30163d65bf6e2/debian/patches/cross_build_mysql.diff";
         hash = "sha256-tzmmLmMXmeDwRVjdpWekDJvSkrIIlslC12HP7XPcm3E=";
       })
+      # Reject certificates issued for another name when connecting to an IPv6 address
+      # Not upstream yet, remove once the KDE patchset includes a fix
+      ./qtbase.patch.d/0013-qtbase-fix-ipv6-certificate-check.patch
       # use appropriate accessors for types made opaque and preserve constness
       (fetchpatch {
         name = "openssl4-compat.patch";
diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0013-qtbase-fix-ipv6-certificate-check.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0013-qtbase-fix-ipv6-certificate-check.patch
new file mode 100644
index 000000000000..9e84df07bcc9
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0013-qtbase-fix-ipv6-certificate-check.patch
@@ -0,0 +1,24 @@
+QSslSocket: do not match certificates when the peer name has no ACE form
+
+QUrl::toAce() returns an empty string for anything that is not a valid host
+name. For an IPv6 peer and a certificate common name such as "Some Company",
+both sides of the comparison were empty and the certificate was accepted.
+
+Reported-by: Mohammed al-Ramadany
+Patch supplied with the report, not yet upstream.
+
+--- a/src/network/ssl/qsslsocket.cpp
++++ b/src/network/ssl/qsslsocket.cpp
+@@ -3032,6 +3032,12 @@
+     }
+ 
+     const QString lowerPeerName = QString::fromLatin1(QUrl::toAce(peerName));
++    // toAce() returns an empty string for anything that is not a valid host
++    // name, for example an IPv6 address. It would also do so for a common name
++    // like "Some Company", and the two empty strings would match.
++    if (lowerPeerName.isEmpty())
++        return false;
++
+     const QStringList commonNames = cert.subjectInfo(QSslCertificate::CommonName);
+ 
+     for (const QString &commonName : commonNames) {

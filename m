From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] qt6.qtbase: fix certificate check for IPv6 addresses
Date: Thu, 31 Dec 2026 17:41:13 +0000
Message-ID: <609911.patch.f7e34501ec16@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911/commits/f7e34501ec16428692f748c535cd0e3c173599d7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231174113.ZMGMz1jMfDYOvgVQvcQukoZ8gxObEBE768b7S150zDo@z>

When connecting to an IPv6 address, QSslSocket accepted a certificate
from a trusted CA whose common name is not a valid host name, for example
"Some Company" or another IPv6 address.

The patch was supplied with the report by Mohammed al-Ramadany and is not
upstream yet. This was submitted to linux-distros and to a few others distros.

OpenBSD ports applied the same fix:
https://cvsweb.openbsd.org/ports/x11/qt6/qtbase/patches/patch-src_network_ssl_qsslsocket_cpp?rev=1.3

Assisted-by: claude:opus (based on the information disclosed in the reporter email)
---
 .../libraries/qt-6/modules/qtbase/default.nix |  4 ++++
 .../qtbase/fix-ipv6-certificate-check.patch   | 24 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/fix-ipv6-certificate-check.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 5b4fd650fd78..e5b5a03e992d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -244,6 +244,10 @@ stdenv.mkDerivation {
     # macdeployqt fixes
     # FIXME: these should probably be a wrapper
     ./macdeployqt-fixes.patch
+
+    # Reject certificates issued for another name when connecting to an IPv6 address
+    # Not upstream yet, remove once a Qt release includes a fix
+    ./fix-ipv6-certificate-check.patch
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/fix-ipv6-certificate-check.patch b/pkgs/development/libraries/qt-6/modules/qtbase/fix-ipv6-certificate-check.patch
new file mode 100644
index 000000000000..9e84df07bcc9
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/fix-ipv6-certificate-check.patch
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

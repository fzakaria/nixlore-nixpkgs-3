From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add system distutils.cfg to disallow all hosts
Date: Sun, 11 Nov 2012 15:42:25 +0000
Message-ID: <185.patch.766e6b26b255@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185/commits/766e6b26b255fba995c7ffc4cc25cc188a845be4
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent distutils, easy_install etc. from downloading dependencies
---
 pkgs/development/interpreters/python/2.7/default.nix   | 1 +
 pkgs/development/interpreters/python/2.7/distutils.cfg | 2 ++
 2 files changed, 3 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/2.7/distutils.cfg

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 098603105410..95630809b9fc 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -74,6 +74,7 @@ let
     postInstall =
       ''
         rm -rf "$out/lib/python${majorVersion}/test"
+        cp ${./distutils.cfg} "$out/lib/python${majorVersion}/distutils/distutils.cfg"
       '';
 
     passthru = {
diff --git a/pkgs/development/interpreters/python/2.7/distutils.cfg b/pkgs/development/interpreters/python/2.7/distutils.cfg
new file mode 100644
index 000000000000..3bcb95066a0b
--- /dev/null
+++ b/pkgs/development/interpreters/python/2.7/distutils.cfg
@@ -0,0 +1,2 @@
+[easy_install]
+allow_hosts = None

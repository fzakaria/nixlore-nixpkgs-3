From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkdmarc: init top-level package using `toPythonApplication`
Date: Tue, 15 Dec 2026 20:31:38 +0000
Message-ID: <602943.patch.27b3ce2ecf1d@nixpkgs.nixlore.dev>
In-Reply-To: <602943@nixpkgs.nixlore.dev>
References: <602943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602943/commits/27b3ce2ecf1d343f4084111723f87c5b7c5543f2
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkdmarc/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ch/checkdmarc/package.nix

diff --git a/pkgs/by-name/ch/checkdmarc/package.nix b/pkgs/by-name/ch/checkdmarc/package.nix
new file mode 100644
index 000000000000..84a2eb7e6e45
--- /dev/null
+++ b/pkgs/by-name/ch/checkdmarc/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.checkdmarc

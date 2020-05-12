From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal_tarot: init at 0.1.0
Date: Tue, 12 May 2020 17:37:59 +0000
Message-ID: <87688.patch.7113ce1131e7@nixpkgs.nixlore.dev>
In-Reply-To: <87688@nixpkgs.nixlore.dev>
References: <87688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87688/commits/7113ce1131e7d6566e87b33de2fe834b2f76b258
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 ++++++
 pkgs/tools/misc/terminal_tarot/default.nix | 25 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/terminal_tarot/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d11e0c0dba2b..22d5fa1e817d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -764,6 +764,12 @@
     githubId = 2093941;
     name = "Alexander Tsamutali";
   };
+  aswan89 = {
+    email = "andrew@swanso.net";
+    github = "aswan89";
+    githubId = 8301892;
+    name = "Andrew Swanson";
+  };
   asymmetric = {
     email = "lorenzo@mailbox.org";
     github = "asymmetric";
diff --git a/pkgs/tools/misc/terminal_tarot/default.nix b/pkgs/tools/misc/terminal_tarot/default.nix
new file mode 100644
index 000000000000..ecb19e44c834
--- /dev/null
+++ b/pkgs/tools/misc/terminal_tarot/default.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "terminal_tarot";
+  version = "v0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "aswan89";
+    repo = pname;
+    rev = version;
+    sha256 = "0s1ahv7904z7z9r062pfgx3dn9z31l4xxq1vpizib969mvvnfg13";
+  };
+
+  cargoSha256 = "1djdm8b4q4s17kvn6392qy1zgm4jz14jzijsc4z6xrrn4mhpayvc";
+
+  meta = with stdenv.lib; {
+    description = "Toy application for making tarot readings at the terminal, Written in Rust";
+    homepage = "https://github.com/aswan89/terminal_tarot";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ maintainers.aswan89 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78dd13023808..9b68aeb4b0e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3371,6 +3371,8 @@ in
 
   teamocil = callPackage ../tools/misc/teamocil { };
 
+  terminal_tarot = callPackage ../tools/misc/terminal_tarot { };
+
   the-way = callPackage ../development/tools/the-way {
     inherit (darwin.apple_sdk.frameworks) AppKit Security;
   };

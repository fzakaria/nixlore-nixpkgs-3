From: "Aaron Bull Schaefer" <aaron@elasticdog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ansible: disable python 3 support
Date: Fri, 27 May 2016 22:52:49 +0000
Message-ID: <15766.patch.f669509e0540@nixpkgs.nixlore.dev>
In-Reply-To: <15766@nixpkgs.nixlore.dev>
References: <15766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15766/commits/f669509e0540cf560f321b026d62ca6805461289
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3 is not supported by Ansible upstream, and trying to run
`nox-review` will not succeed if we don't explicitly disable it.
---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7766ae41e91..f75f4f541819 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -799,6 +799,7 @@ in modules // {
   ansible = buildPythonPackage rec {
     version = "1.9.4";
     name = "ansible-${version}";
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "https://releases.ansible.com/ansible/${name}.tar.gz";
@@ -831,6 +832,7 @@ in modules // {
   ansible2 = buildPythonPackage rec {
     version = "2.1.0.0";
     name = "ansible-${version}";
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "http://releases.ansible.com/ansible/${name}.tar.gz";

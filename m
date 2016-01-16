From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mezzanine: disable pypy
Date: Sat, 16 Jan 2016 21:26:08 +0000
Message-ID: <12432.patch.5be28250cbe7@nixpkgs.nixlore.dev>
In-Reply-To: <12432@nixpkgs.nixlore.dev>
References: <12432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12432/commits/5be28250cbe7bafbfaa14c6f40fd61356f4e07b6
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #12405.
---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7818d8e9d515..c00f285aee54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10479,6 +10479,8 @@ in modules // {
       sha256 = "1cd7d3dji8q4mvcnf9asxn8j109pd5g5d5shr6xvn0iwr35qprgi";
     };
 
+    disabled = isPyPy;
+
     buildInputs = with self; [ pyflakes pep8 ];
     propagatedBuildInputs = with self; [
       django_1_6 filebrowser_safe grappelli_safe bleach tzlocal beautifulsoup4

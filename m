From: "Ronny Pfannschmidt" <opensource@ronnypfannschmidt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fetchpypi: add forgotten .tgz extension
Date: Sun, 29 Jan 2017 11:31:50 +0000
Message-ID: <22257.patch.df6185bf7aa8@nixpkgs.nixlore.dev>
In-Reply-To: <22257@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257/commits/df6185bf7aa83cb1c5f8f0c9b313e291d05eb743
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed36cfcd7f74..ae725532c5d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -55,7 +55,7 @@ let
         urls = concatMap (ext: mkurls { inherit name kind ext;}) exts;
    });
 
-  fetchSource = args: fetchPypiMirror (args // { kind = "source"; exts=[".tar.gz" ".zip"]; });
+  fetchSource = args: fetchPypiMirror (args // { kind = "source"; exts=[".tar.gz" ".zip" ".tgz"]; });
   fetchWheel = args: fetchPypiMirror (args // rec { kind ="py${_firstChar python.majorVersion}"; exts = ["-${kind}-none-any.whl"];});
   fetchUniversalWheel = args: fetchPypiMirror (args // rec { kind = "py2.py3"; exts = ["-${kind}-none-any.whl"];});
 in {

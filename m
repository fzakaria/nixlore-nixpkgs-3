From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: send pip output to stderr
Date: Tue, 24 Jan 2017 10:14:52 +0000
Message-ID: <22086.patch.7af2d3d6e2bf@nixpkgs.nixlore.dev>
In-Reply-To: <22086@nixpkgs.nixlore.dev>
References: <22086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22086/commits/7af2d3d6e2bf54e606c93887668fcc23d9355559
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/build-python-package-setuptools.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
index f077533ecfe4..c6e21ff4fede 100644
--- a/pkgs/development/interpreters/python/build-python-package-setuptools.nix
+++ b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
@@ -49,7 +49,7 @@ in attrs // {
       export PATH="$tmp_path/bin:$PATH"
       export PYTHONPATH="$tmp_path/${python.sitePackages}:$PYTHONPATH"
       mkdir -p $tmp_path/${python.sitePackages}
-      ${bootstrapped-pip}/bin/pip install -e . --prefix $tmp_path
+      ${bootstrapped-pip}/bin/pip install -e . --prefix $tmp_path >&2
     fi
     ${postShellHook}
   '';

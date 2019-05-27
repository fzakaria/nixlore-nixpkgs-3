From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.salmon-mail: fix build
Date: Mon, 27 May 2019 12:48:19 +0000
Message-ID: <62117.patch.f0c37c009907@nixpkgs.nixlore.dev>
In-Reply-To: <62117@nixpkgs.nixlore.dev>
References: <62117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62117/commits/f0c37c009907b530e8ff463a6b9fbfb0fc1c15a1
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/salmon-mail/default.nix           | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
index 958962bda2ae..98ef437e6d96 100644
--- a/pkgs/development/python-modules/salmon-mail/default.nix
+++ b/pkgs/development/python-modules/salmon-mail/default.nix
@@ -10,6 +10,18 @@ buildPythonPackage rec {
     sha256 = "cb2f9c3bf2b9f8509453ca8bc06f504350e19488eb9d3d6a4b9e4b8c160b527d";
   };
 
+  # Salmon mail has some issues with python-daemon which is why they set an
+  # upper bound for the version. See:
+  # https://github.com/moggers87/salmon/issues/90
+  # https://github.com/moggers87/salmon/blob/3.1.0/setup.py#L10
+  #
+  # Anyway, those issues seem to be related to installation only, as far as I
+  # understand, so let's just remove the version upper bound.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "python-daemon<2.2.0" "python-daemon"
+  '';
+
   checkInputs = [ nose jinja2 mock ];
   propagatedBuildInputs = [ chardet dnspython lmtpd python-daemon six ];
 

From: "shak-mar" <shakmar@openmailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Explain substituteInPlace
Date: Fri, 16 Jun 2017 07:54:33 +0000
Message-ID: <26616.patch.b9a3a3b6a25b@nixpkgs.nixlore.dev>
In-Reply-To: <26616@nixpkgs.nixlore.dev>
References: <26616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26616/commits/b9a3a3b6a25b998893a1d861849890792b9e664b
X-GitHub-Login: photm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the 'print…' substitutions wouldn't be necessary, but since
the output confused me while packaging, I thought I'd protect others
from wasting their precious time on the same matter.
---
 .../networking/instant-messengers/pybitmessage/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix b/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
index f3ab07b97296..582ff687d59b 100644
--- a/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
@@ -15,6 +15,7 @@ pythonPackages.buildPythonApplication rec {
   propagatedBuildInputs = with pythonPackages; [ msgpack pyqt4 ] ++ [ openssl ];
 
   preConfigure = ''
+    # Remove interaction and misleading output
     substituteInPlace setup.py \
       --replace "nothing = raw_input()" pass \
       --replace 'print "It looks like building the package failed.\n" \' pass \

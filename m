From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] skopeo: 0.1.18 -> 0.1.22 fix whitespace
Date: Wed, 28 Jun 2017 16:46:59 +0000
Message-ID: <26935.patch.dd484418a194@nixpkgs.nixlore.dev>
In-Reply-To: <26935@nixpkgs.nixlore.dev>
References: <26935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26935/commits/dd484418a194c46a861dae83cfd59671154dd1e2
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/skopeo/path.patch | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/skopeo/path.patch b/pkgs/development/tools/skopeo/path.patch
index 35dec5aecbfd..eb3c54ae66c4 100644
--- a/pkgs/development/tools/skopeo/path.patch
+++ b/pkgs/development/tools/skopeo/path.patch
@@ -6,7 +6,7 @@ index 50e29b2..7108df5 100644
  import (
  	"fmt"
  	"os"
-+        "path/filepath"
++	"path/filepath"
  
  	"github.com/Sirupsen/logrus"
  	"github.com/containers/image/signature"
@@ -14,11 +14,11 @@ index 50e29b2..7108df5 100644
  	policyPath := c.GlobalString("policy")
  	var policy *signature.Policy // This could be cached across calls, if we had an application context.
  	var err error
-+        var dir string
-+        if policyPath == "" {
-+              dir, err = filepath.Abs(filepath.Dir(os.Args[0]))
-+              policyPath = dir + "/../etc/default-policy.json"
-+        }
++	var dir string
++	if policyPath == "" {
++		dir, err = filepath.Abs(filepath.Dir(os.Args[0]))
++		policyPath = dir + "/../etc/default-policy.json"
++	}
  	if c.GlobalBool("insecure-policy") {
  		policy = &signature.Policy{Default: []signature.PolicyRequirement{signature.NewPRInsecureAcceptAnything()}}
  	} else if policyPath == "" {

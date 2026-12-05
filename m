From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] bash: fix build on e2k
Date: Sat, 05 Dec 2026 09:45:00 +0000
Message-ID: <597868.patch.174c480e9e5f@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/174c480e9e5fb6f56350496f5494f7482b5fce66
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094500.SqZkjNRPcu71ctRrQ2OW_6iOiCor7psl69Mg-N4JIck@z>

---
 pkgs/shells/bash/5.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..2c7fabfe7396 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -132,6 +132,11 @@ lib.warnIf (withDocs != null)
       # /dev/fd is optional on FreeBSD. we need it to work when built on a system
       # with it and transferred to a system without it! This includes linux cross.
       "bash_cv_dev_fd=absent"
+    ]
+    # This is similar to the FreeBSD situation above, but here we force both
+    # compiler to use the older C standard, as lcc doesn't support c23
+    ++ lib.optionals stdenv.hostPlatform.isElbrus [
+      "CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc -std=gnu17"
     ];
 
     strictDeps = true;

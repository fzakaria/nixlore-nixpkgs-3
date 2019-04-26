From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Fri, 26 Apr 2019 12:49:31 +0000
Message-ID: <59258.c487044954@nixpkgs.nixlore.dev>
In-Reply-To: <59258@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#issuecomment-487044954
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what test failures you saw, but looking at results I get locally, some of the test failures are due to some test files not being installed.  This is fixable in Tahoe-LAFS itself with this patch:
```
diff --git a/setup.py b/setup.py
index 361e2c5dc..2e7cabfb4 100644
--- a/setup.py
+++ b/setup.py
@@ -249,7 +249,7 @@ setup(name="tahoe-lafs", # also set in __init__.py
                 "test": PleaseUseTox,
                 },
       package_dir = {'':'src'},
-      packages=find_packages('src'),
+      packages=find_packages('src') + ['allmydata.test.plugins'],
       classifiers=trove_classifiers,
       python_requires="<3.0",
       install_requires=install_requires,

```

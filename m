From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/88] blivet: Simplify the no-hawkey.patch
Date: Sun, 25 Dec 2016 06:10:52 +0000
Message-ID: <21403.patch.5a3b198da869@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/5a3b198da869e31c20d5729be17353464785c33b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hawkey is normally used to get package versions and we have used
nix-store -qR to query the full dependency graph.

However, for just checking the versions for programs we have in $PATH it
should suffice to just traverse $PATH and run a regex on the package
name and version without walking the whole dependency graph.

I've used the latter only because we might have wrapped programs, but
after running the tests it turns out that we really don't need such an
overhead.

Also, it's quite a nuisance if we want to run tests in an isolated
environment where we don't have access to the store database (which
nix-store -q is trying to open).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../python-modules/blivet/no-hawkey.patch     | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/no-hawkey.patch b/pkgs/development/python-modules/blivet/no-hawkey.patch
index 714efad5bf52..7237596620cf 100644
--- a/pkgs/development/python-modules/blivet/no-hawkey.patch
+++ b/pkgs/development/python-modules/blivet/no-hawkey.patch
@@ -1,30 +1,29 @@
 diff --git a/blivet/tasks/availability.py b/blivet/tasks/availability.py
-index 61426c6..bfa466b 100644
+index 7811be1..9e94cb2 100644
 --- a/blivet/tasks/availability.py
 +++ b/blivet/tasks/availability.py
-@@ -19,9 +19,11 @@
+@@ -19,9 +19,10 @@
  #
  # Red Hat Author(s): Anne Mulhern <amulhern@redhat.com>
  
 +import re
 +import os
-+import subprocess
  import abc
  from distutils.version import LooseVersion
 -import hawkey
  
  from six import add_metaclass
  
-@@ -37,6 +39,8 @@ import logging
+@@ -37,6 +38,8 @@ import logging
  log = logging.getLogger("blivet")
  
  CACHE_AVAILABILITY = True
-+NIX_STOREPATH_RE = re.compile('^/nix/store/[a-z0-9]+-([^-]+)-(.*)$',
++NIX_STOREPATH_RE = re.compile('^/nix/store/[a-z0-9]+-([^/]+?)-([^/]*)/.*$',
 +                              re.IGNORECASE)
  
  
  class ExternalResource(object):
-@@ -153,22 +157,24 @@ class PackageMethod(Method):
+@@ -153,22 +156,22 @@ class PackageMethod(Method):
              :rtype: LooseVersion
              :raises AvailabilityError: on failure to obtain package version
          """
@@ -52,14 +51,12 @@ index 61426c6..bfa466b 100644
 +            lambda p: p.startswith('/nix/store/'),
 +            [os.path.realpath(p) for p in bin_searchpath.split(':')]
 +        )):
-+            graph = subprocess.check_output(['nix-store', '-qR', store_path])
-+            for sp in graph.splitlines():
-+                match = NIX_STOREPATH_RE.match(sp.decode('utf-8'))
-+                if match is None:
-+                    continue
-+                if match.group(1) != self.package.package_name:
-+                    continue
-+                return LooseVersion(match.group(2))
++            match = NIX_STOREPATH_RE.match(store_path)
++            if match is None:
++                continue
++            if match.group(1) != self.package.package_name:
++                continue
++            return LooseVersion(match.group(2))
 +
 +        raise AvailabilityError("Could not determine package version for %s" % self.package.package_name)
  

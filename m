From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Sun, 14 Apr 2019 19:06:51 +0000
Message-ID: <59347.c483042533@nixpkgs.nixlore.dev>
In-Reply-To: <59347@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#issuecomment-483042533
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `checkPhase` definitely does something, because the log output is different:

```diff
--- nocheck.txt 2019-04-14 19:37:14.927437916 +0100
+++ check.txt   2019-04-14 19:37:18.031466371 +0100
@@ -538,4 +538,33 @@
 wrapping `/nix/store/...-rapid-photo-downloader-0.9.14/bin/analyze-pv-structure'...
 Rewriting #!/nix/store/lmwk7mg8y79m3izdxdlckdn385x7jgl7-python3-3.7.3/bin/python3.7 to #!/nix/store/lmwk7mg8y79m3izdxdlckdn385x7jgl7-python3-3.7.3
 wrapping `/nix/store/...-rapid-photo-downloader-0.9.14/bin/rapid-photo-downloader'...
+running install tests
+running test
+running egg_info
+writing rapid_photo_downloader.egg-info/PKG-INFO
+writing dependency_links to rapid_photo_downloader.egg-info/dependency_links.txt
+writing entry points to rapid_photo_downloader.egg-info/entry_points.txt
+writing requirements to rapid_photo_downloader.egg-info/requires.txt
+writing top-level names to rapid_photo_downloader.egg-info/top_level.txt
+reading manifest file 'rapid_photo_downloader.egg-info/SOURCES.txt'
+reading manifest template 'MANIFEST.in'
+warning: no files found matching '*.txt' under directory 'raphodo'
+warning: no previously-included files matching '*~' found anywhere in distribution
+warning: no previously-included files matching '*.pyc' found anywhere in distribution
+warning: no previously-included files matching '*~1~' found anywhere in distribution
+warning: no previously-included files matching '*~2~' found anywhere in distribution
+warning: no previously-included files matching '*bak' found anywhere in distribution
+warning: no previously-included files found matching 'raphodo/test.py'
+warning: no previously-included files found matching 'raphodo/test2.py'
+no previously-included directories found matching 'tasks'
+no previously-included directories found matching 'raphodo/tests'
+no previously-included directories found matching 'debian'
+no previously-included directories found matching 'images'
+writing manifest file 'rapid_photo_downloader.egg-info/SOURCES.txt'
+running build_ext
+
+----------------------------------------------------------------------
+Ran 0 tests in 0.000s
+
+OK
 postPatchMkspecs
```

...and parts fail without `exiftool` in `checkInputs`:

```diff
--- check.txt   2019-04-14 19:37:18.031466371 +0100
+++ check-without-exiftool.txt  2019-04-14 19:38:00.453815232 +0100
@@ -562,6 +562,7 @@
 no previously-included directories found matching 'images'
 writing manifest file 'rapid_photo_downloader.egg-info/SOURCES.txt'
 running build_ext
+ERROR:root:Unable to compare ExifTool version number:
 
 ----------------------------------------------------------------------
 Ran 0 tests in 0.000s
```

But as far as I can tell, there aren't any actual unit tests in the upstream source. The program *does* contain a bunch of doctests, but they don't appear to run by default, and at least one has a comment stating that it requires actual hardware plugged in before it will pass.

...that said, I'm not seeing a meaningful difference in build time with and without `checkPhase`, so I'd be inclined to leave it as is should the author ever decide to add a proper test suite. Is there a compelling reason to disable it instead?

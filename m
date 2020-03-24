From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 21:43:26 +0000
Message-ID: <83317.rc397479809@nixpkgs.nixlore.dev>
In-Reply-To: <83317.patch.da164cbba598@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev> <83317.patch.da164cbba598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#discussion_r397479809
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/001.proj.patch b/pkgs/development/python-modules/pyproj/001.proj.patch
> @@ -1,47 +1,64 @@
> [...]
> + import pytest
> + 
> +@@ -17,6 +18,16 @@
> +     with tempfile.TemporaryDirectory() as tmpdir:
> +         tmp_data_dir = os.path.join(tmpdir, "proj")
> +         shutil.copytree(data_dir, tmp_data_dir)
> ++        # Data copyed from the store are readonly (causes cleanup problem).
> ++        # Make they are writable

:+1: for commenting on what's being done here, and for what purpose.

But let's use proper grammar and spelling:

```suggestion
+        # Data copied from the store are readonly (causes cleanup problem).
+        # Make them are writable.
```

or

```suggestion
+        # Data copied from the store is readonly (causes cleanup problem).
+        # Make it are writable.
```

("Data" can be plural in English, but is more commonly used as a singular, even though it derives from the Latin plural to "datum".)

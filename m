From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 22:05:52 +0000
Message-ID: <83317.rc397490342@nixpkgs.nixlore.dev>
In-Reply-To: <83317.patch.da164cbba598@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev> <83317.patch.da164cbba598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#discussion_r397490342
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/001.proj.patch b/pkgs/development/python-modules/pyproj/001.proj.patch
> @@ -1,47 +1,64 @@
> [...]
> ++        # Make they are writable
> ++        for r, d, files in os.walk(tmp_data_dir):
> ++            stat_info = os.stat(r)
> ++            os.chmod(r, stat_info.st_mode | stat.S_IWUSR)
> ++            for f in files:
> ++                fpath = os.path.join(r, f)
> ++                stat_info = os.stat(fpath)
> ++                os.chmod(fpath, stat_info.st_mode | stat.S_IWUSR)

Variable `stat_info` could be inlined without much loss of comprehensibility.
```suggestion
+                os.chmod(fpath, os.stat(fpath).st_mode | stat.S_IWUSR)
```

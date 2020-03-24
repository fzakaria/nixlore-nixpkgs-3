From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 22:12:14 +0000
Message-ID: <83317.rc397493112@nixpkgs.nixlore.dev>
In-Reply-To: <83317.rc397478134@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev> <83317.rc397478134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#discussion_r397493112
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/001.proj.patch b/pkgs/development/python-modules/pyproj/001.proj.patch
> @@ -1,47 +1,64 @@
> [...]
> ++                fpath = os.path.join(r, f)
> ++                stat_info = os.stat(fpath)
> ++                os.chmod(fpath, stat_info.st_mode | stat.S_IWUSR)
> ++
> +         try:
> +             os.remove(os.path.join(str(tmp_data_dir), "ntv2_0.gsb"))
> +         except OSError:
> +Seulement dans b/test: .conftest.py.swp

Oups, I did not mean to include those :sweat_smile:

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 31 Jan 2019 09:00:08 +0000
Message-ID: <54530.rc252581188@nixpkgs.nixlore.dev>
In-Reply-To: <54530.patch.3c3ac19c43ef@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev> <54530.patch.3c3ac19c43ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#discussion_r252581188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/dvc/dvc-daemon.patch b/pkgs/applications/version-management/dvc/dvc-daemon.patch
> @@ -0,0 +1,21 @@
> [...]
> +-    if not is_binary():
> +-        cmd += ['-m', 'dvc']
> +-    cmd += ['daemon', '-q'] + args
> +-
> +-    env = fix_env()
> +-    file_path = os.path.abspath(inspect.stack()[0][1])
> +-    env['PYTHONPATH'] = os.path.dirname(os.path.dirname(file_path))
> ++    cmd = ["dvc", "daemon", "-q"] + args

Please do make use of `$out`. That way, it will also work as expected if multiple versions of dvc are installed.

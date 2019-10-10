From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 10 Oct 2019 06:46:41 +0000
Message-ID: <54530.rc333352828@nixpkgs.nixlore.dev>
In-Reply-To: <54530.rc252581188@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev> <54530.rc252581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#discussion_r333352828
X-GitHub-Login: Rakesh4G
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

Can we do something like this: 
In default.nix :
add
`postPatch = ''
    substituteInPlace dvc/daemon.py --subst-var-by dvc "$out/bin/dvc"
  '';`

in patch file
modify
`cmd = [ "dvc" , "daemon", "-q"] + args to cmd = [ "@dvc@" , "daemon", "-q"] + args`

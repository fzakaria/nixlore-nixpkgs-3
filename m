From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Wed, 04 Dec 2019 20:33:18 +0000
Message-ID: <73194.rc353967767@nixpkgs.nixlore.dev>
In-Reply-To: <73194.patch.327b6b51cec3@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev> <73194.patch.327b6b51cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194#discussion_r353967767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "ffmpeg-python";
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    sha256 = "09s19kvgc4f0g05z3xjj8w15xcwbabmv3j0i1vppii978srms8k5";
> +    inherit pname version;
> +  };
> +

```suggestion

  nativeBuildInputs = [ pytestrunner ];
```
to avoid:
```
builder for '/nix/store/lr2xs105hj9q0f6hsa1n5q9bzr83v9p5-python3.8-ffmpeg-python-0.2.0.drv' failed with exit code 1; last 10 log lines:
      dist = best[req.key] = env.best_match(
    File "/nix/store/793ld8znz8abpkiwryyzdqhcgd6pqzfv-python3.8-setuptools-41.6.0/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1065, in best_match
      return self.obtain(req, installer)
    File "/nix/store/793ld8znz8abpkiwryyzdqhcgd6pqzfv-python3.8-setuptools-41.6.0/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1077, in obtain
      return installer(requirement)
    File "/nix/store/793ld8znz8abpkiwryyzdqhcgd6pqzfv-python3.8-setuptools-41.6.0/lib/python3.8/site-packages/setuptools/dist.py", line 787, in fetch_build_egg
      return cmd.easy_install(req)
    File "/nix/store/793ld8znz8abpkiwryyzdqhcgd6pqzfv-python3.8-setuptools-41.6.0/lib/python3.8/site-packages/setuptools/command/easy_install.py", line 673, in easy_install
      raise DistutilsError(msg)
  distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')
```

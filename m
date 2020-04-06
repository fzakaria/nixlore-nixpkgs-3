From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: init at 1.0.1
Date: Mon, 06 Apr 2020 18:39:37 +0000
Message-ID: <83163.c609967808@nixpkgs.nixlore.dev>
In-Reply-To: <83163@nixpkgs.nixlore.dev>
References: <83163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83163#issuecomment-609967808
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with a glib related error:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-83163/build.nix
builder for '/nix/store/kpb32mb19qdixpmynmj8rsvmx7qq38y8-shortwave-1.0.1.drv' failed with exit code 2; last 10 log lines:
      state, ifile, source_dirs, dependencies)
    File "/nix/store/9z5fg8ia4lr10nqglk3jlwyd7xcqadzk-meson-0.53.2/lib/python3.7/site-packages/mesonbuild/modules/gnome.py", line 229, in _get_gresource_dependencies
      pc, stdout, stderr = Popen_safe(cmd, cwd=state.environment.get_source_dir())
    File "/nix/store/9z5fg8ia4lr10nqglk3jlwyd7xcqadzk-meson-0.53.2/lib/python3.7/site-packages/mesonbuild/mesonlib.py", line 1090, in Popen_safe
      stdout=stdout, stderr=stderr, **kwargs)
    File "/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/lib/python3.7/subprocess.py", line 800, in __init__
      restore_signals, start_new_session)
    File "/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/lib/python3.7/subprocess.py", line 1551, in _execute_child
      raise child_exception_type(errno_num, err_msg, err_filename)
  FileNotFoundError: [Errno 2] No such file or directory: 'glib-compile-resources': 'glib-compile-resources'
cannot build derivation '/nix/store/s9cqj30k1hdgw34pgl2kylvk9y77pyff-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 157 copied (537.2 MiB), 132.2 MiB DL]
error: build of '/nix/store/s9cqj30k1hdgw34pgl2kylvk9y77pyff-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83163
1 package failed to build:
shortwave
```

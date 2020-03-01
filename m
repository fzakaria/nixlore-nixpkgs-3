From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Sun, 01 Mar 2020 19:02:21 +0000
Message-ID: <81207.c593132350@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-593132350
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to start it on my computer, and I get this error while running with my regular user:
```
2020-03-01 19:52:06,620 | ERROR | ulauncher: except_hook() | Uncaught exception
Traceback (most recent call last):
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/bin/..ulauncher-wrapped-wrapped", line 29, in <module>
    main()
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/main.py", line 128, in main
    window = UlauncherWindow.get_instance()
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/utils/decorator/singleton.py", line 19, in wrapper
    instance = fn(*args, **kwargs)
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 55, in get_instance
    return cls()
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 65, in __new__
    new_object.finish_initializing(builder)
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 98, in finish_initializing
    self.init_theme()
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 227, in init_theme
    self.init_styles(theme.compile_css())
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/utils/Theme.py", line 119, in compile_css
    generated_css = self._get_path_for_generated_css()
  File "/nix/store/m2dqq3jr4dqr99ywg8j06yzdx3nz1r4j-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/utils/Theme.py", line 138, in _get_path_for_generated_css
    rmtree(new_theme_dir)
  File "/nix/store/fxpc54y7r5jdjgrgb98inybkn22fm0vz-python3-3.6.10/lib/python3.6/shutil.py", line 486, in rmtree
    _rmtree_safe_fd(fd, path, onerror)
  File "/nix/store/fxpc54y7r5jdjgrgb98inybkn22fm0vz-python3-3.6.10/lib/python3.6/shutil.py", line 444, in _rmtree_safe_fd
    onerror(os.unlink, fullname, sys.exc_info())
  File "/nix/store/fxpc54y7r5jdjgrgb98inybkn22fm0vz-python3-3.6.10/lib/python3.6/shutil.py", line 442, in _rmtree_safe_fd
    os.unlink(name, dir_fd=topfd)
PermissionError: [Errno 13] Permission denied: 'theme.css'
```
When I run it as root (which is bad °o°), it works perfectly expect all extensions crash. I don't know why, but probably because it is launched from the root space instead of the user space.

Let me know if you want more testing :)

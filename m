From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ray (python package)
Date: Tue, 14 Apr 2020 18:55:06 +0000
Message-ID: <72175.c613620879@nixpkgs.nixlore.dev>
In-Reply-To: <72175@nixpkgs.nixlore.dev>
References: <72175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72175#issuecomment-613620879
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in this as well, when I try to use any sort of non-local mode with ray installed in a nix-shell environment via pip, it throws errors launching redis.   

```
File "/home/mjlbach/Repositories/box-physics/_build/pip_packages/lib/python3.7/site-packages/ray/services.py", line 474, in start_ray_process
    preexec_fn=preexec_fn if sys.platform != "win32" else None)
  File "/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/lib/python3.7/subprocess.py", line 800, in __init__
    restore_signals, start_new_session)
  File "/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/lib/python3.7/subprocess.py", line 1551, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/home/mjlbach/Repositories/box-physics/_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/thirdparty/redis/src/redis-server': '/home/mjlbach/Repositories/box-physics/_build/pip_packages/lib/python3.7/site-packages/ray/core/src/ray/thirdparty/redis/src/redis-server'
```
Even though redis-server exists at the aforemention path. It fails to launch when I attempt to execute redis directly.

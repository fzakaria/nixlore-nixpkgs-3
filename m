From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.celery: 4.4.0 -> 4.4.2
Date: Wed, 18 Mar 2020 19:56:27 +0000
Message-ID: <82871.c600829483@nixpkgs.nixlore.dev>
In-Reply-To: <82871@nixpkgs.nixlore.dev>
References: <82871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82871#issuecomment-600829483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failure due to python3.8 is not supported by celery yet:
```
builder for '/nix/store/1y7hinnnzddi9qqjh42wrzyr62lqzr99-python3.8-celery-4.4.2.drv' failed with exit code 1; last 10 log lines:

    Traceback (most recent call last):
      File "/nix/store/yhvjg3gkpf7r84kpacav5jdz90izjys2-python3.8-celery-4.4.2/lib/python3.8/site-packages/celery/app/trace.py", line 362, in trace_task
        raise InvalidTaskError(
    celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping

      warn(RuntimeWarning(

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  = 1 failed, 2415 passed, 150 skipped, 5 deselected, 37 warnings in 136.17s (0:02:16) =
cannot build derivation '/nix/store/zsapjm3xcprqg8rjrwy0rls9kb3ay93i-python3.8-django-raster-0.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aspp0p2a4xnc4l47hv1hsii7li3xppyc-python3.8-djmail-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/67ndvbzhkiwkpgp32hpzg21fhn2swpl5-python3.8-flower-0.9.3.drv': 1 dependencies couldn't be built
```

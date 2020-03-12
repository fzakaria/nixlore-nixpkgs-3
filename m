From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: 0.15 -> 0.17
Date: Thu, 12 Mar 2020 13:27:56 +0000
Message-ID: <82355.c598185468@nixpkgs.nixlore.dev>
In-Reply-To: <82355@nixpkgs.nixlore.dev>
References: <82355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82355#issuecomment-598185468
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer are you sure that is due to the `httplib2` update? The build [already failed on Hydra](https://hydra.nixos.org/build/114198877) and my `nix-review` output looks pretty identical:
```
builder for '/nix/store/hi36j9xv7q0zwyj66lyiqlx8vs4g5935-python3.8-celery-4.4.0.drv' failed with exit code 1; last 10 log lines:

    Traceback (most recent call last):
      File "/nix/store/846fz80fiz97cjyyqzq6zgmsamaahrvx-python3.8-celery-4.4.0/lib/python3.8/site-packages/celery/app/trace.py", line 362, in trace_task
        raise InvalidTaskError(
    celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping

      warn(RuntimeWarning(

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  = 2403 passed, 145 skipped, 2 deselected, 40 warnings, 1 error in 99.12s (0:01:39) =
```

My `nix-review` process is still running:
```
[2/367/383 built (48 failed), 2836 copied (16488.0/16499.3 MiB), 4414.5 MiB DL] building python3.7-pytorch-1.2.0 (buildPhase): [1424/2994] Building NVCC (Device) object caffe2/CMakeFiles/torch.dir/__/aten/src/AT 
```

But once it's finished I can also post the output. Currently the build failures seem to be unrelated (though there are way more than expected :o). I'm not sure about the behaviour at run-time but I did quickly test this update on my system via GooBook, Ansible, and NixOps.

Also: Should I switch the target branch to `staging`?

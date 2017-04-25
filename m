From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 12:42:24 +0000
Message-ID: <25057.c297017587@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-297017587
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output of the nixops deploy call with the passAsFile additions and the extra --debug in the __ init __.py script in nixops/backends
```
secure........> copying closure...
Traceback (most recent call last):
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/bin/..nixops-wrapped-wrapped", line 951, in <module>
    args.op()
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/bin/..nixops-wrapped-wrapped", line 379, in op_deploy
    repair=args.repair, dry_activate=args.dry_activate)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/deployment.py", line 989, in deploy
    self._deploy(**kwargs)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/deployment.py", line 964, in _deploy
    max_concurrent_copy=max_concurrent_copy)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/deployment.py", line 656, in copy_closures
    tasks=self.active.itervalues(), worker_fun=worker)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/parallel.py", line 41, in thread_fun
    result_queue.put((worker_fun(t), None))
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/deployment.py", line 652, in worker
    m.copy_closure_to(m.new_toplevel)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/backends/__init__.py", line 336, in copy_closure_to
    ssh.run_command("nix-store -j 4 -r --debug --ignore-unknown " + ' '.join(closure), check=False)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/ssh_util.py", line 286, in run_command
    return nixops.util.logged_exec(cmd, self._logger, **kwargs)
  File "/nix/store/v5wgxmfhawxq725ny2fx2hrh4z3yhd6i-nixops-1.5pre0_abcdef/lib/python2.7/site-packages/nixops/util.py", line 76, in logged_exec
    stderr=subprocess.STDOUT)
  File "/nix/store/acsc2d6r6x6z9cdnks4ff5n0n84sw96z-python-2.7.13/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/acsc2d6r6x6z9cdnks4ff5n0n84sw96z-python-2.7.13/lib/python2.7/subprocess.py", line 1024, in _execute_child
    raise child_exception
OSError: [Errno 7] Argument list too long
```

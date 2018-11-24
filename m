From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update.nix: Run update scripts in parallel
Date: Sat, 24 Nov 2018 12:23:38 +0000
Message-ID: <50977.c441364274@nixpkgs.nixlore.dev>
In-Reply-To: <50977@nixpkgs.nixlore.dev>
References: <50977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50977#issuecomment-441364274
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I combine this PR and my PR, and run the following:
```
$ nix-shell maintainers/scripts/update.nix --argstr package python3.pkgs.scikit-bio

Going to be running update for following packages:
 - python3.7-scikit-bio-0.5.4

Press Enter key to continue...

Running update for:
 - python3.7-scikit-bio-0.5.4: UPDATING ...
Traceback (most recent call last):
  File "/nix/store/wvs5gqzwfqgb0165b1yixpx02vq3r1kh-update.py", line 66, in <module>
    main(args.max_workers, args.keep_going, args.packages)
  File "/nix/store/wvs5gqzwfqgb0165b1yixpx02vq3r1kh-update.py", line 35, in main
    future.result()
  File "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/lib/python3.7/concurrent/futures/_base.py", line 425, in result
    return self.__get_result()
  File "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/lib/python3.7/concurrent/futures/_base.py", line 384, in __get_result
    raise self._exception
  File "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/lib/python3.7/concurrent/futures/thread.py", line 57, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/wvs5gqzwfqgb0165b1yixpx02vq3r1kh-update.py", line 11, in run_update_script
    subprocess.run(package['updateScript'], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, check=True)
  File "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/lib/python3.7/subprocess.py", line 466, in run
    with Popen(*popenargs, **kwargs) as process:
  File "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/lib/python3.7/subprocess.py", line 769, in __init__
    restore_signals, start_new_session)
  File "/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/lib/python3.7/subprocess.py", line 1516, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
OSError: [Errno 8] Exec format error: '/nix/store/isf8fnzhhid3gm2nd6ajyjmgw2daj7j9-update-python'

```

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 17 Oct 2019 21:05:46 +0000
Message-ID: <71221.c543361719@nixpkgs.nixlore.dev>
In-Reply-To: <71221@nixpkgs.nixlore.dev>
References: <71221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71221#issuecomment-543361719
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue apperars to be
```
Traceback (most recent call last):
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/bin/meson", line 11, in <module>
    sys.exit(main())
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 224, in main
    return run(sys.argv[1:], launcher)
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 213, in run
    return run_script_command(args[1], args[2:])
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 161, in run_script_command
    return module.run(script_args)
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/scripts/gtkdochelper.py", line 259, in run
    options.mode)
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/scripts/gtkdochelper.py", line 130, in build_gtkdoc
    gtkdoc_run_check(scan_cmd, abs_out)
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/scripts/gtkdochelper.py", line 67, in gtkdoc_run_check
    p, out = Popen_safe(cmd, cwd=cwd, env=env, stderr=subprocess.STDOUT)[0:2]
  File "/nix/store/j7frdsf219fbdg383fhrifg1gw7p3hgd-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonlib.py", line 967, in Popen_safe
    stdout=stdout, stderr=stderr, **kwargs)
  File "/nix/store/lqg58f3cnjrgwdhr70hwcf6b555iqnsf-python3-3.7.5/lib/python3.7/subprocess.py", line 800, in __init__
    restore_signals, start_new_session)
  File "/nix/store/lqg58f3cnjrgwdhr70hwcf6b555iqnsf-python3-3.7.5/lib/python3.7/subprocess.py", line 1551, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
OSError: [Errno 8] Exec format error: 'gtkdoc-scan'
```
likely latest gtk-doc broke something for darwin.
Should probably report this, it seems gtk-doc releases lately have regressions.
Looks like they need help anyway so I try to get them in.

I'll look into it.

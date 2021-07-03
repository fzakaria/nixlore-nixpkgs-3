From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Sat, 03 Jul 2021 20:44:27 +0000
Message-ID: <88711.c873467650@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-873467650
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `python -m venv` work for my own local non-cross-compile I added the following to my `shell.nix`:

    shellHook = ''
      unset _PYTHON_HOST_PLATFORM
      unset _PYTHON_SYSCONFIGDATA_NAME
    '';

To add context as to what the first command generates when run on it's own:
```
$ ./venv/bin/python3.7 -Im ensurepip --upgrade --default-pip
Traceback (most recent call last):
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/runpy.py", line 193, in _run_module_as_main
    "__main__", mod_spec)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/ensurepip/__main__.py", line 5, in <module>
    sys.exit(ensurepip._main())
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/ensurepip/__init__.py", line 214, in _main
    default_pip=args.default_pip,
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/ensurepip/__init__.py", line 127, in _bootstrap
    return _run_pip(args + [p[0] for p in _PROJECTS], additional_paths)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/ensurepip/__init__.py", line 32, in _run_pip
    runpy.run_module("pip", run_name="__main__", alter_sys=True)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/runpy.py", line 205, in run_module
    return _run_module_code(code, init_globals, run_name, mod_spec)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/runpy.py", line 96, in _run_module_code
    mod_name, mod_spec, pkg_name, script_name)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/__main__.py", line 23, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/cli/main.py", line 10, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/cli/autocompletion.py", line 9, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/cli/main_parser.py", line 7, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/cli/cmdoptions.py", line 24, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/cli/progress_bars.py", line 12, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/utils/logging.py", line 18, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/utils/misc.py", line 31, in <module>
  File "/run/user/1000/tmpss5v1dzh/pip-20.1.1-py2.py3-none-any.whl/pip/_internal/locations.py", line 64, in <module>
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/sysconfig.py", line 513, in get_path
    return get_paths(scheme, vars, expand)[name]
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/sysconfig.py", line 503, in get_paths
    return _expand_vars(scheme, vars)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/sysconfig.py", line 172, in _expand_vars
    _extend_dict(vars, get_config_vars())
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/sysconfig.py", line 551, in get_config_vars
    _init_posix(_CONFIG_VARS)
  File "/nix/store/47a4zzrphdhd3ayl992szy0h6abvdqkz-python3-3.7.10/lib/python3.7/sysconfig.py", line 422, in _init_posix
    _temp = __import__(name, globals(), locals(), ['build_time_vars'], 0)
ModuleNotFoundError: No module named '_sysconfigdata__linux_x86_64-linux-gnu'
```

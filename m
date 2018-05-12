From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pants build fails on import error
Date: Sat, 12 May 2018 15:19:47 +0000
Message-ID: <40405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40405
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Pants cannot be executed: `pants --version`, produces
```
Traceback (most recent call last):
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/bin/.pants-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/pants_loader.py", line 69, in main
    PantsLoader.run()
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/pants_loader.py", line 65, in run
    cls.load_and_execute(entrypoint)
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/pants_loader.py", line 55, in load_and_execute
    module = importlib.import_module(module_path)
  File "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/pants_exe.py", line 12, in <module>
    from pants.bin.pants_runner import PantsRunner
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/pants_runner.py", line 12, in <module>
    from pants.bin.remote_pants_runner import RemotePantsRunner
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/remote_pants_runner.py", line 17, in <module>
    from pants.pantsd.pants_daemon import PantsDaemon
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/pantsd/pants_daemon.py", line 18, in <module>
    from pants.bin.daemon_pants_runner import DaemonExiter, DaemonPantsRunner
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/daemon_pants_runner.py", line 19, in <module>
    from pants.bin.local_pants_runner import LocalPantsRunner
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/local_pants_runner.py", line 9, in <module>
    from pants.bin.goal_runner import GoalRunner
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/goal_runner.py", line 13, in <module>
    from pants.bin.engine_initializer import EngineInitializer
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/bin/engine_initializer.py", line 29, in <module>
    from pants.init.options_initializer import OptionsInitializer
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/init/options_initializer.py", line 17, in <module>
    from pants.init.plugin_resolver import PluginResolver
  File "/nix/store/csqsh4kdqzkn7fk2vfm5qqcvbhcwg8r8-pantsbuild.pants-1.5.0/lib/python2.7/site-packages/pants/init/plugin_resolver.py", line 17, in <module>
    from wheel.install import WheelFile
ImportError: No module named wheel.install
```
### Steps to reproduce

* install `pantsbuild 1.5.0`
* create a `pants` file in a directory
* run `pants --version`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132002.1c22feb9b0a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(bruno): `"unstable-18.09pre139651.6db7f92cc2a"`
 - channels(root): `"nixos-18.03.132002.1c22feb9b0a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40405

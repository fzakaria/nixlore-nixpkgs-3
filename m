From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: nspawn container tests fail with "Permission denied" creating /var/run when extra-sandbox-paths contains paths under /var or /run
Date: Sun, 27 Dec 2026 22:28:59 +0000
Message-ID: <608249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608249
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227222859.lzVasIlNzg9eCdr6W8Hlf01jdlN7EGTEEaGee7jvb_s@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

While updating the [borgmatic-exporter package](https://github.com/NixOS/nixpkgs/pull/608222#issuecomment-8131077732) I noticed that the test failed in the setup phase. Note that my system runs 26.11 and not unstable but the same behaviour is confirmed with unstable.
In general running a NixOS container test fails early in the test driver's `_init_nspawn_environment()` when the Nix daemon's `extra-sandbox-paths` contains any path below `/var` or `/run`.
In my case I use ccache and followed the wiki.nixos.org guide (i.e. `programs.ccache.enable = true;` and `nix.settings.extra-sandbox-paths = [ config.programs.ccache.cacheDir ];`)

The driver tries to create `/var/run` as a symlink to `/run`, but `/var` is read-only inside the sandbox, so `ln` fails with Permission denied. The driver already works around a read-only `/run` (it mounts a tmpfs over it), but it
never handles a read-only `/var`, so creation of the `/var/run` symlink fails.

### Steps to reproduce

My relevant nix config, note the addition of ccache to the `extra-sandbox-paths`:
```nix
  # set path for nix builds
  nix.settings.extra-sandbox-paths = [ config.programs.ccache.cacheDir ];
  # cache c compilations
  programs.ccache.enable = true;

   nix.settings = {
        sandbox = true;
        auto-allocate-uids = true;
        extra-system-features = [ "uid-range" ];
        experimental-features = [
          "auto-allocate-uids"
          "cgroups"

          "nix-command"
          "flakes"
        ];
        sandbox-paths = [ "/dev/net" ];
  };
```
or as rendered config
```
experimental-features = auto-allocate-uids cgroups nix-command flakes
sandbox = true
sandbox-fallback = false
sandbox-paths = /dev/net
extra-platforms = x86_64-linux
extra-sandbox-paths = /run/binfmt /nix/store/qwb1y3s33dzxz621xwifn0z1w5mdvlab-qemu-x86_64-binfmt-P /var/cache/ccache
extra-system-features = uid-range
```
### Minimal reproducer
```nix
Make sure to be able to run container tests firsts and then run a random container test but add `--option sandbox-paths '/var/tmp'` (which mimics the behavior of ccache in the sanbox).

This uses the current unstable and a bogus non-cached (empty test).


nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/c721c1d561518047817ec13b614e59a0097eff84.tar.gz"; pkgs = import nixpkgs {}; in pkgs.testers.runNixOSTest { name = "repro-nspawn-varrun-readonly"; containers.machine = {}; testScript = "machine.start(); machine.succeed(\"true\")"; }' --option sandbox-paths '/var/tmp'
```
### Expected behaviour

The container test starts.

### Screenshots

_No response_

### Relevant log output
```console
ln: failed to create symbolic link '/var/run': Permission denied
Traceback (most recent call last):
  File "/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py", line 173, in main
    with Driver(
         ~~~~~~^
        config=config,
        ^^^^^^^^^^^^^^
    ...<4 lines>...
        interactive=bool(args.interactive),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ) as driver:
    ^
  File "/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 239, in __enter__
    self._init_nspawn_environment()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 275, in _init_nspawn_environment
    subprocess.run(["ln", "-s", "/run", "/var/run"], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/lib/python3.14/subprocess.py", line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['ln', '-s', '/run', '/var/run']' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.3.9, NixOS, 26.11 (Zokor), 26.11.20261227.6aa7b2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/f6m1z1j3pnf9kn1v4xdj7mp9q60zq99p-source`

### Notify maintainers

@NixOS/test-driver

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608249

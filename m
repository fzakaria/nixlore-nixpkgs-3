From: "abliss" <abliss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package `gitfs` doesn't work (needs to write `/var/lib/gitfs`)
Date: Tue, 17 Sep 2019 21:41:00 +0000
Message-ID: <68986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68986
X-GitHub-Login: abliss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `gitfs` tool from the `gitfs` package does not work.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i gitfs`
2. `git init tmp`
3. `mkdir -p mnt`
4. `gitfs tmp mnt`

**Expected behavior**
git repo mounted

**Additional context**
backtrace:
```
Traceback (most recent call last):
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/bin/.gitfs-wrapped", line 11, in <module>
    sys.exit(mount())
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/__init__.py", line 20, in mount
    start_fuse()
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/mounter.py", line 108, in start_fuse
    args = parse_args(parser)
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/mounter.py", line 40, in parse_args
    return Args(parser)
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/utils/args.py", line 63, in __init__
    self.config = self.build_config(parser.parse_args())
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/utils/args.py", line 72, in build_config
    return self.check_args(self.set_defaults(args))
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/utils/args.py", line 142, in set_defaults
    value = value(args)
  File "/nix/store/sz4i95ad37mb27vdvndf4kyhw6gbh9vg-gitfs-0.4.5.1/lib/python2.7/site-packages/gitfs/utils/args.py", line 173, in get_repo_path
    return tempfile.mkdtemp(dir="/var/lib/gitfs")
  File "/nix/store/9kigl3bk51mfn0484y72w3zlm7d8ws76-python-2.7.16/lib/python2.7/tempfile.py", line 339, in mkdtemp
    _os.mkdir(file, 0700)
OSError: [Errno 2] No such file or directory: '/var/lib/gitfs/tmpU1yKxn'
```
Package definition: https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/pkgs/tools/filesystems/gitfs/default.nix
Gitfs wiki demanding undconditional write access to `/var/lib/gitfs`:
https://wiki.archlinux.org/index.php/Gitfs#Write_access_to_/var/lib/gitfs
Problematic line upstream: https://github.com/presslabs/gitfs/blob/master/gitfs/utils/args.py#L175

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.75-ts1, Debian GNU/Linux, 7 (wheezy)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2pre6377_954d1f4d`
 - channels(abliss): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/e/abliss/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68986

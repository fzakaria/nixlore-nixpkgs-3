From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.mysqlclient fails to build
Date: Sun, 10 Mar 2019 17:26:10 +0000
Message-ID: <57263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57263
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In current master branch pythonPackages.mysqlclient fails to build.

### Steps to reproduce

Checkout nixpkgs on revision 132a9a0c32b8e2c1c0f97cb27d2e980a7c5e554c and run:
```sh
$> nix build -f . pythonPackages.mysqlclient
builder for '/nix/store/1wcp8ym36476w0h89ayqxcm936fm4xrq-python2.7-mysqlclient-1.4.2.post1.drv' failed with exit code 1; last 10 log lines:
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 16, in <module>
      metadata, options = get_config()
    File "/build/mysqlclient-1.4.2.post1/setup_posix.py", line 51, in get_config
      libs = mysql_config("libs")
    File "/build/mysqlclient-1.4.2.post1/setup_posix.py", line 29, in mysql_config
      raise EnvironmentError("%s not found" % (_mysql_config_path,))
  EnvironmentError: mysql_config not found
[0 built (1 failed), 5 copied (55.7 MiB), 10.4 MiB DL]
error: build of '/nix/store/1wcp8ym36476w0h89ayqxcm936fm4xrq-python2.7-mysqlclient-1.4.2.post1.drv' failed            
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 18.09.2327.37694c8cc0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2327.37694c8cc0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57263

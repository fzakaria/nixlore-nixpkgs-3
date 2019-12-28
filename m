From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-containers unit options could use lists
Date: Sat, 28 Dec 2019 18:08:53 +0000
Message-ID: <76620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76620
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The docker-containers systemd services set strings for systemd options that can accept a list, like ExecStopPost and ExecStartPre: https://github.com/NixOS/nixpkgs/blob/59b0ab21e798647c97327a11e46715cc2734210f/nixos/modules/virtualisation/docker-containers.nix#L190

In my case I'd like to append an unrelated poststop task (a sqlite vacuum). If the options were set to lists I could just have my command merged, but because they're strings I need to mkForce and copy in the upstream commands.

**To Reproduce**
Create a config like:
```
    docker-containers.foo = {
      ...
    };
    systemd.services.docker-foo = {
      serviceConfig = {
        ExecStopPost = [ "echo foo" ];
      };
    };
```

This results in an error: "systemd.services.docker-foo.serviceConfig.ExecStopPost has conflicting definitions".

**Expected behavior**
Multiple poststop declarations in the resulting unit, like what happens with `ExecStopPost = [ "echo one" "echo two" ];`

**Additional context**
This is vaguely related to https://github.com/NixOS/nixpkgs/pull/76480, which also has to do with making `docker-containers` more flexible. 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.18-galliumos, GalliumOS, 3.1 (Bismuth)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(simon): `"nixpkgs-20.03pre206486.a8fc904c7c0"`
 - nixpkgs: `/home/simon/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - virtualisation
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76620

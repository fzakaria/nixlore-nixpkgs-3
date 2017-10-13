From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build i2p's wrapper when overriding jdk and jre
Date: Fri, 13 Oct 2017 01:23:37 +0000
Message-ID: <30378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30378
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following errors occurred when I tried to install `i2p`:

```
building path(s) ‘/nix/store/d097dqrar1jws3ljdwiv43ri70hkyf7f-wrapper-3.5.32’
... ...
building
--------------------
Wrapper Build System
using /tmp/nix-build-wrapper-3.5.32.drv-0/wrapper_3.5.32_src/./build.xml
--------------------
Picked up JAVA_TOOL_OPTIONS: -Djava.home=/nix/store/s3i207v15r63g4bnx0jg7yhkw7fya178-oraclejdk-8u144/lib/openjdk/jre/
Unable to locate tools.jar. Expected to find it in /nix/store/s3i207v15r63g4bnx0jg7yhkw7fya178-oraclejdk-8u144/lib/openjdk/jre/lib/tools.jar
... ...
There has been an error prior to that:
java.lang.Error: java.io.FileNotFoundException: /nix/store/s3i207v15r63g4bnx0jg7yhkw7fya178-oraclejdk-8u144/lib/openjdk/jre/lib/tzdb.dat (No such file or directory)
... ...
```

It is because I override `jdk` and `jre` to Oracle's implementation and [i2p's definition presumes openjdk is used](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/i2p/default.nix#L13).

### Steps to reproduce

Add this to `configuration.nix`:

```
  nixpkgs = {
    config = {
      packageOverrides = pkgs: {
        jdk = pkgs.oraclejdk8;
        jre = pkgs.oraclejre8;
      };
    };
  };
```

Add  `i2p` to `environment.systemPackages` and run `nix-rebuild switch`.

## Technical details

* System: 17.09.1502.19879836d1 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1502.19879836d1
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30378

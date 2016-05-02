From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.stack doesn't properly have network access (when run inside Docker)
Date: Mon, 02 May 2016 17:47:35 +0000
Message-ID: <15168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15168
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Context: we're trying out nix inside docker images, because in our environment it's easier to get access to machines with multi-user Docker installs than with multi-user nix setups.

The problem is with the "stack" executable.  The observed behavior is that all stack commands fail, because when they try to reach for the network, they get an error.  But other binaries that use networking work just fine.  For example, I can execute `wget` commands within the container.

I'm not yet sure if this is a problem with stack or a problem with the base images distributed on Docker hub by [the user/org "nixos"](https://hub.docker.com/r/nixos/nix/).  I assume these are "official" based on the name?
### Steps to reproduce

Put the following text in a Dockerfile, and run `docker build .`.
``` Dockerfile
FROM nixos/nix:1.10
RUN nix-env --version && nix-env -iA nixpkgs.gnutar
ENV NIX_PATH=nixpkgs=http://nixos.org/releases/nixpkgs/nixpkgs-16.09pre82345.3994a23/nixexprs.tar.xz
RUN nix-env -iA nixpkgs.bashInteractive
RUN nix-env -f "<nixpkgs>" -iA haskellPackages.stack

RUN which -a stack && \
    stack --version && \
    stack new hello
```
The output will end with:
```
Step 6 : RUN which -a stack &&     stack --version &&     stack new hello
 ---> Running in b192f2debb29
/root/.nix-profile/bin/stack
Version 1.0.4.3 x86_64
Downloading template "new-template" to create project "hello" in hello/ ...
FailedConnectionException2 "raw.githubusercontent.com" 443 True getProtocolByName: does not exist (no such protocol name: tcp)
```
## Technical details
- System: It's docker, so it should be reproducible.  I ran it on a RHEL 7.2 (kernel 3.10.0-327.10.1.el7.x86_64) machine and an ubuntu 14.04.4 machine (kernel 3.19.0-28-generic).
- Nix version: 1.10, determined by the docker base image
- Nixpkgs version: I've tried with various releases. The above Dockerfile points uses a recent nightly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15168

From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker basics don't work on 17.09
Date: Wed, 14 Feb 2018 21:16:47 +0000
Message-ID: <34978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34978
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see the following warning in the logs and the simplest Dockerfile doesn't work:
```
dockerd[1392]: time="2018-02-14T21:34:21.715068209+01:00" level=warning msg="failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev
```
### Steps to reproduce
User is in group docker and `virtualization.<snip>.docker.enable = true;` is in configuration.nix.

Dockerfile:
```
from ubuntu:latest
# Set environment variables.
ENV HOME /root

# Define working directory.
WORKDIR /root

# Define default command.
CMD ["bash"]
```
build script
```
docker build -t ubuntu_test_box .
```
Running the built container:
```
docker run ubuntu_test_box
```
`docker ps -a | grep ubuntu_test_box`:
```
24da0c037771        ubuntu_test_box     "bash"                   11 minutes ago      Exited (0) 11 minutes ago                       goofy_lewin
```
The exit happens without user interaction, i.e. it crashed.

Expected result is a container that stays up until it is terminated.

## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34978

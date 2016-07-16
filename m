From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libui: init at 3.1a
Date: Sat, 16 Jul 2016 09:22:38 +0000
Message-ID: <17005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17005
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the library for Linux, even though it's supposed to be cross-platform. I'm not sure how to go about when creating a cross-platform package.

I have tested to build the package on NixOS 16.03 and Alpine Linux 3.3 inside a Docker container. The library comes with a test application that I built and ran successfully on NixOS:

![screenshot](http://i.imgur.com/KBtRANi.png)

I used the following Dockerfile for Alpine to run the test:

``` docker
FROM alpine:3.3

RUN apk add --update bzip2 gnupg perl curl sudo bash && \
    rm -rf /var/cache/apk/*

ENV LANG en_US.utf8
RUN adduser -h /home/tester -D -s /bin/bash tester
RUN addgroup sudo
RUN addgroup tester sudo
RUN echo " tester      ALL=(ALL:ALL) NOPASSWD: ALL" >> /etc/sudoers

WORKDIR /home/tester
USER tester

ENV USER tester

RUN curl https://nixos.org/nix/install | sh

RUN mkdir libui-nix
ADD default.nix libui-nix/default.nix
ADD shell.nix libui-nix/shell.nix
RUN source .nix-profile/etc/profile.d/nix.sh && nix-build libui-nix/shell.nix
```

Just put the Dockerfile in the same dir as `default.nix` and run `docker build -t libui-nix .`
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17005
base-commit: 59c9a88a6b690a5e577c71b95494e99cfe6fa816

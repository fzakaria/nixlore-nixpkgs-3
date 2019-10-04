From: "trevorcook" <trevorcook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd installation of docker is incomplete.
Date: Fri, 04 Oct 2019 15:55:42 +0000
Message-ID: <70407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70407
X-GitHub-Login: trevorcook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is difficult to get docker working with systemd. When installing docker from nixpkgs (on Ubuntu) it installs `docker.service` but not `docker.socket` (a dependency of `docker.service`), and the `ExecStar`t path in the `.service` file is wrong. Starting `dockerd` manually works as expected.

**To Reproduce**
On a mult-user nix system, I install docker, link the systemd files, and start the service

    > sudo -i nix-env -i docker
    > sudo su
    root> systemctl link /root/.nix-profile/etc/systemd/system/*
    root> [ctrl-d]
    > sudo systemctl start docker
    Failed to start docker.service: Unit docker.socket not found.

**Expected behavior**
Aside from a running `dockerd` after that last command, I would expect the directory structure, post `nix-env -i` to be:

     /root/.nix-profile/etc/systemd/system/
                                     | - docker.service
                                     | - docker.socket
Instead, I get:

     /root/.nix-profile/etc/systemd/system/
                                     | - docker.service

**Additional context**

I'm working on a fix and will submit a pull request if I am able. In the meanwhile, here is what I've discovered so far...

The relevant section of nixpkgs/docker is line [149](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix#L149)

      install -Dm644 ./components/engine/contrib/init/systemd/docker.service $out/etc/systemd/system/docker.service

There are both files, `.service` and `.socket`, at the [docker-ce source](https://github.com/docker/docker-ce/tree/master/components/engine/contrib/init/systemd). So I imagine the fix is something along the lines of adding the following.

      install -Dm644 ./components/engine/contrib/init/systemd/docker.socket $out/etc/systemd/system/docker.socket

Manually copying the file to `/etc/systemd/system/docker.socket` uncovers another error, however. The `ExecStart` path of `docker.service` was never patched.

    ExecStart=/usr/bin/dockerd -H fd://

To fix this I had to copy the `docker.service` file from the store and put it at `/etc/systemd/system/docker.service`--replacing the symlink. Then I pasted the appropriate store path to `dockerd` in the `ExecStart` entry and everything worked.

**Additional Suggestion**
I imagine there's good reason that the missing file isn't included. Pure speculation, but probably because the socket file is left up to the NixOS side of the house. It was really hard for me to get to this point of understanding what was going on here and how to get this working. I really love nix but issues like this make me hesitate recommending it as a cross platform solution.

To make `nixpkgs` a more powerful cross-platform solution (in this case), my first suggestion is to include an attribute in the `docker` derivation, `withSystemd`. It would build on the `docker` derivation by additionally handling the part where the `systemd` files are initialized. Similarly, others could include `withSystemV-debian`, etc. Is this an appropriate approach? I feel like I could implement something like this, but would want to know if it's appropriate first.

Next, my understanding is that `nix` doesn't really want to mess with peoples configurations. That's fine, but it should be made explicit at install time that the user is expected to complete the installation (by creating the appropriate links, `systemctl enable`, ... or whatever the case may be). Perhaps there's a way to echo a message from `nix-env` that doesn't get lost in all the build output noise?

Finally, it'd be great if we could leverage--for non-NixOS--the `config` and `options` from NixOS. There's scattered information out there, but I haven't had great success. But this is going a lot wider in scope than this bug report. Thanks for reading!

**Metadata**

    >nix run nixpkgs.nix-info -c nix-info -m
    [1 copied, 0.0 MiB DL]
     - system: `"x86_64-linux"`
     - host os: `Linux 4.15.0-65-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
     - multi-user?: `yes`
     - sandbox: `no`
     - version: `nix-env (Nix) 2.2.2`
     - channels(tcook): `""`
     - channels(root): `"nixpkgs-20.03pre194957.bef773ed53f"`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70407

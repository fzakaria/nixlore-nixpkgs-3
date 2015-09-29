From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker service not starting with ZFS storage driver.
Date: Tue, 29 Sep 2015 04:28:33 +0000
Message-ID: <10127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10127
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. First issue here so bare with me please.

I am using the unstable channel of NixOS and have my root partition on ZFS. Naturally i wanted to use the ZFS storage driver for Docker however when I set the option `virtualisation.docker.storageDriver` the docker systemd service fails to start and gives this error:

```
Error starting daemon: error initializing graphdriver: driver not supported
```

It appears the only storageDriver option I can set and have docker work is `devicemapper`.

My apologies if I am missing something here but I even tried to create a new ZFS volume for docker and mounted it on `/var/lib/docker` with no change in error. I looked at the source code for what triggers the error and noticed a different error is shown if your filesystem is wrong or what not and that this error appears specific to docker not supporting it as if its components were not installed.

Perhaps I am missing the obvious in that docker just does not have zfs support however it is listed as a valid option for the `virtualisation.docker.storageDriver` option. If this is the case then it should be removed from the valid options there.

Thank you for all your work on the awesomeness that is Nix/NixOS!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10127

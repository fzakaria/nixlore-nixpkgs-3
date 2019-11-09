From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative Docker containers are always wanted by multi-user.target
Date: Sat, 09 Nov 2019 13:40:21 +0000
Message-ID: <73111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73111
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a Docker container which I would like to run on a systemd timer at a certain time but I do not want to have it run on every boot of my machine.

Declarative Docker containers seem to be [hardcoded to be wanted by the multi-user.target](https://github.com/NixOS/nixpkgs/blob/f3282c8d1e0ce6ba5d9f6aeddcfad51d879c7a4a/nixos/modules/virtualisation/docker-containers.nix#L168), so having them available as a service for running them on-demand but not start automatically on boot is not possible to my knowledge (which isn't much yet when it comes to Nix, feel free to educate me).
I have tried setting the `systemd.services.docker-<name>.wantedBy = [];` but that didn't override it.

**To Reproduce**
Steps to reproduce the behavior:
1. Declare a Docker container with `docker-contianers.<name>`
2. Don't want it to run on boot
3. Notice that it runs on boot with no obvious way to disable it

**Expected behavior**
An obvious flag to deactivate autostart like `docker-contianers.<name>.startOnBoot = false;` and/or `docker-contianers.<name>.wantedBy = [];`.

**Additional context**
[The Docker container I want to run on a timer](https://hub.docker.com/repository/docker/atemu12/dnscrypt-proxy-generate-blacklist)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.9, NixOS, 19.09.1151.8e3698fee4b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1155.bae4d7daa01, nixos-unstable-20.03pre200231.7827d3f4497"`
 - channels(atemu): `"nixos-19.09.1155.bae4d7daa01, nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - virtualisation
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73111

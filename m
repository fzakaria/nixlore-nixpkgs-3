From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker doesn't use apparmor when enabled
Date: Fri, 06 Nov 2026 02:47:02 +0000
Message-ID: <22953.c6675484205@nixpkgs.nixlore.dev>
In-Reply-To: <22953@nixpkgs.nixlore.dev>
References: <22953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22953#issuecomment-6675484205
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause found, and a fix is up in #583848.

**Cause:** dockerd only sets `process.apparmorProfile` in the OCI spec when containerd's `apparmor.HostSupports()` is true, and that requires `/sbin/apparmor_parser` to exist. NixOS has no `/sbin`, so it is always false. runc never receives a profile (it was `null` in the container's `config.json`), which is why containers stay `unconfined` and `--security-opt apparmor=<nonexistent>` is accepted without error.

**Workaround** until the PR lands:
```nix
{ pkgs, lib, config, ... }: {
  security.apparmor.enable = true;
  security.apparmor.packages = [ pkgs.apparmor-profiles ];

  # moby only includes <tunables/global> in its generated docker-default
  # profile if this file exists; otherwise loading fails with
  # "Failed to find declaration for: @{HOMEDIRS}"
  security.apparmor.includes."tunables/global" = ''
    include "${pkgs.apparmor-profiles}/etc/apparmor.d/tunables/global"
  '';

  systemd.services.docker.path = [ pkgs.apparmor-parser ];
  systemd.tmpfiles.rules = [
    "d /sbin 0755 root root -"
    "L+ /sbin/apparmor_parser - - - - ${pkgs.apparmor-parser}/bin/apparmor_parser"
  ];
}
```
Then **recreate** the containers (the profile is applied at creation) and check:
```
cat /proc/$(docker inspect -f '{{.State.Pid}}' <container>)/attr/current
docker-default (enforce)
```
Verified with Docker 29.9.2, runc 1.5.2, AppArmor 4.1.7.

*Disclosure: investigation and this comment were prepared with Claude Code (Claude Sonnet 5.5); I reviewed and tested the result.*

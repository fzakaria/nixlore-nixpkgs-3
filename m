From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative containers broken since systemd-219
Date: Wed, 02 Dec 2015 17:58:14 +0000
Message-ID: <11408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11408
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS declarative containers (`containers.<name>.*`) have been broken since the upgrade to systemd-219 (fe952a42a7898574a1a2f5ac4b386c6bdd713b2e). The containers fail to start. There is nothing relevant in `dmesg`, and the system journal looks like this:
```
Dec 02 10:14:45 mugen systemd[1]: Starting Container 'quassel'...
Dec 02 10:14:45 mugen container quassel[786]: Spawning container quassel on /var/lib/containers/quassel.
Dec 02 10:14:45 mugen container quassel[786]: Press ^] three times within 1s to kill container.
Dec 02 10:14:45 mugen container quassel[786]: Container quassel failed with error code 1.
Dec 02 10:14:45 mugen systemd[1]: container@quassel.service: main process exited, code=exited, status=1/FAILURE
Dec 02 10:14:45 mugen container quassel[795]: cat: /run/containers/quassel.pid: No such file or directory
Dec 02 10:14:45 mugen systemd[1]: container@quassel.service: control process exited, code=exited status=1
Dec 02 10:14:45 mugen systemd[1]: Failed to start Container 'quassel'.
Dec 02 10:14:45 mugen systemd[1]: Unit container@quassel.service entered failed state.
Dec 02 10:14:45 mugen systemd[1]: container@quassel.service failed.
Dec 02 10:14:45 mugen systemd[1]: container@quassel.service holdoff time over, scheduling restart.
```
A minimal configuration which reproduces this is:
`quassel.nix`:
```
{ config, lib, pkgs, ... }:
{
  services.openssh.enable = true;
  environment.systemPackages = with pkgs; [
    openssl
  ];
  users.mutableUsers = false;
}
```
`configuration.nix`:
```
...
  containers.quassel = {
    autoStart = true;
    config = import ./quassel.nix;
  };
...
```
@edolstra Is there any way I can help debug this further?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11408

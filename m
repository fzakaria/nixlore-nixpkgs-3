From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autossh cannot connect on boot.
Date: Tue, 04 Sep 2018 09:24:40 +0000
Message-ID: <46030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46030
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have configured an autosshservice in my system, but when I reboot the computer, it refuses to connect, failing with errors like this:

Aug 30 10:03:46 juliana autossh[1177]: ssh child pid is 2164
Aug 30 10:03:46 juliana autossh[1177]: OpenSSH_7.7p1, OpenSSL 1.0.2o  27 Mar 2018
Aug 30 10:03:46 juliana autossh[1177]: debug2: resolving "autossh.endpoint" port 22
Aug 30 10:03:46 juliana autossh[1177]: ssh: Could not resolve hostname autossh.endpoint: Name or service not known
Aug 30 10:03:46 juliana autossh[1177]: ssh exited with error status 255; restarting ssh
Aug 30 10:03:52 juliana autossh[1177]: starting ssh (count 14)
Aug 30 10:03:52 juliana autossh[1177]: ssh child pid is 2773
Aug 30 10:03:52 juliana autossh[1177]: OpenSSH_7.7p1, OpenSSL 1.0.2o  27 Mar 2018

Aug 30 10:03:52 juliana autossh[1177]: debug2: resolving "autossh.endpoint" port 22
Aug 30 10:03:52 juliana autossh[1177]: ssh: Could not resolve hostname autossh.endpoint: Name or service not known
Aug 30 10:03:52 juliana autossh[1177]: ssh exited with error status 255; restarting ssh
Aug 30 10:04:00 juliana autossh[1177]: starting ssh (count 15)
Aug 30 10:04:00 juliana autossh[1177]: ssh child pid is 2807
Aug 30 10:04:00 juliana autossh[1177]: OpenSSH_7.7p1, OpenSSL 1.0.2o  27 Mar 2018
Aug 30 10:04:00 juliana autossh[1177]: debug2: resolving "autossh.endpoint" port 22
Aug 30 10:04:00 juliana autossh[1177]: ssh: Could not resolve hostname autossh.endpoint: Name or service not known
Aug 30 10:04:00 juliana autossh[1177]: ssh exited with error status 255; restarting ssh
Aug 30 10:04:06 juliana systemd[1]: autossh-simmons.service: Main process exited, code=killed, status=14/ALRM
Aug 30 10:04:06 juliana systemd[1]: autossh-simmons.service: Failed with result 'signal'.

From a brief research, it seems depending on the "network" systemd service is too early. I will try using a different one and make a PR  if it solves the issue.

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.2, NixOS, 18.09.git.c27d3d2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-17.09pre113138.96457d26dd"`
 - channels(ravloony): `"nixos-17.09pre105622.f0fac3b578"`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46030

From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshguard doesn't start ("No such file or directory")
Date: Tue, 02 Jan 2018 07:36:50 +0000
Message-ID: <33313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33313
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that there is something wrong with sshguard. I enabled it, no additional configuration. But it doesn't start.

The log shows the following:

> Jan 02 07:26:11 HOSTNAME systemd[1076]: sshguard.service: Failed at step NAMESPACE spawning /nix/store/40abbrf8bybnj8bsf1xrzr2f771ggr39-sshguard-2.0.0/bin/sshguard: **No such file or directory**
> Jan 02 07:26:11 HOSTNAME systemd[1]: sshguard.service: Main process exited, code=exited, status=226/NAMESPACE
> Jan 02 07:26:11 HOSTNAME systemd[1077]: sshguard.service: Failed at step NAMESPACE spawning /nix/store/i8f2vk393pz3a445vjvvzkgca78qa6c4-unit-script/bin/sshguard-post-start: **No such file or directory**

Which is very peculiar, since both paths do exist and are marked executable:

> -r-xr-xr-x 2 root root 2.2K Jan  1  1970 /nix/store/40abbrf8bybnj8bsf1xrzr2f771ggr39-sshguard-2.0.0/bin/sshguard
> -r-xr-xr-x 2 root root 578 Jan  1  1970 /nix/store/i8f2vk393pz3a445vjvvzkgca78qa6c4-unit-script/bin/sshguard-post-start


### Steps to reproduce

Include sshguard in configuration (services.sshguard.enable = true;) -- that's it.


## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

[root@HOSTNAME:~]# nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.72, NixOS, 17.09.2594.af6aacddc18 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2594.af6aacddc18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33313

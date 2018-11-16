From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh-add doesn't work anymore
Date: Fri, 16 Nov 2018 14:17:47 +0000
Message-ID: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ssh-add id_rsa` returns:

> Could not open a connection to your authentication agent.

Service is running fine:

> │   │ ├─ssh-agent.service
>         │   │ │ └─15643 /nix/store/d1apkn1yhlyc2nxy8nb92lz04a3w8i1f-openssh-7.7p1/bin/ssh-agent -a /run/user/1111/ssh-agent
> 

### Steps to reproduce

configuration.nix:
> programs.ssh.startAgent = true;


`ssh-add id_rsa` # but it's unlikely this will also work on your machine

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.git.a4c4cbb (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50455

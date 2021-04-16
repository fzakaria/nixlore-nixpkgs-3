From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Fri, 16 Apr 2021 01:51:16 +0000
Message-ID: <50455.c820849736@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-820849736
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `  programs.ssh.startAgent = true;`
but ssh-agent.service is not running
```
[root@hetzner-AX41-UEFI-ZFS-NVME:/etc/nixos]# systemctl list-units ssh-agent.service --all
  UNIT LOAD ACTIVE SUB DESCRIPTION
0 loaded units listed.
To show all installed unit files use 'systemctl list-unit-files'.
```
running with a flake on 
```
  # latest nixos-unstable build April 7 2021
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/3d1a7716d7f1fccbd7d30ab3b2ed3db831f43bde";
```

rebooting doesn't change anything

I also have 
```
  services = {
    openssh = {
      enable = true;
      permitRootLogin = "prohibit-password";
      passwordAuthentication = false;
      challengeResponseAuthentication = false;
    };
  };
```

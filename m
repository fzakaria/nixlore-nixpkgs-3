From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab backups fail
Date: Thu, 17 Oct 2019 20:22:21 +0000
Message-ID: <71124.c543346002@nixpkgs.nixlore.dev>
In-Reply-To: <71124@nixpkgs.nixlore.dev>
References: <71124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71124#issuecomment-543346002
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this machine, the folder is empty after each nixos-rebuild switch. 


```
[root@lab:~]# ls -l /var/gitlab/state/config/initializers/ | wc -l
121

[root@lab:~]# nixos-rebuild switch -I nixos-config=/var/src/configuration/lab/configuration.nix
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for mil...
setting up tmpfiles

[root@lab:~]# ls -l /var/gitlab/state/config/initializers/ | wc -l
2
```

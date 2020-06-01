From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.2.2756 -> 15.5.6
Date: Mon, 01 Jun 2020 17:13:39 +0000
Message-ID: <89031.c636994184@nixpkgs.nixlore.dev>
In-Reply-To: <89031@nixpkgs.nixlore.dev>
References: <89031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89031#issuecomment-636994184
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to run on Ubuntu 18.04.
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-89031]$ teamviewer

Init...
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
Aborted (core dumped)

[nix-shell:~/.cache/nixpkgs-review/pr-89031]$ teamviewer info

 TeamViewer                           15.5.6  (DEB) 

 TeamViewer ID:                        
Try restarting the TeamViewer daemon (e.g. teamviewer --daemon restart)

 teamviewerd status                   ● teamviewerd.service - TeamViewer remote control daemon
     Loaded: loaded (/etc/systemd/system/teamviewerd.service; enabled; vendor preset: enabled)
     Active: active (running) since Mon 2020-03-23 18:25:40 EDT; 2 months 8 days ago
   Main PID: 2539 (teamviewerd)
      Tasks: 21 (limit: 4915)
     CGroup: /system.slice/teamviewerd.service
             └─2539 /opt/teamviewer/tv_bin/teamviewerd -d

Warning: some journal files were not opened due to insufficient permissions. 
```

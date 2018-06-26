From: "lemmarathon" <lemmarathon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux module broken
Date: Tue, 26 Jun 2018 03:32:59 +0000
Message-ID: <36648.c400166972@nixpkgs.nixlore.dev>
In-Reply-To: <36648@nixpkgs.nixlore.dev>
References: <36648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36648#issuecomment-400166972
X-GitHub-Login: lemmarathon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just how insecure is using /tmp anyway?

@yesbox systemd already creates private directories in /tmp, so if using /tmp with umask 077 is insecure, then tmux would be the least of our concerns. Principle of least surprise would dictate that `programs.tmux.secureSocket = false` by default.
```
[lemmarathon@nixos:~]$ ls -l /tmp
drwx------ 3 root        root             60 Jun 25 22:00 systemd-private-cf199b0f312047138ef3c83ed3a3f878-systemd-timesyncd.service-aEyyKe
drwx------ 2 root        root             60 Jun 25 23:14 tmux-0
drwx------ 2 lemmarathon lemmarathon      60 Jun 25 23:25 tmux-1004
```

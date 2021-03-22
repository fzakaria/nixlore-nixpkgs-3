From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 fails intermittently with linux 5.3
Date: Mon, 22 Mar 2021 17:54:41 +0000
Message-ID: <69862.c804270948@nixpkgs.nixlore.dev>
In-Reply-To: <69862@nixpkgs.nixlore.dev>
References: <69862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69862#issuecomment-804270948
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[clever@system76:~/nixpkgs2]$ git rev-parse HEAD
f5e8bdd07d1afaabf6b37afc5497b1e498b8046f
[root@nas:~]# uname -a
Linux nas 5.4.106 #1-NixOS SMP Wed Mar 17 16:03:58 UTC 2021 x86_64 GNU/Linux
[root@nas:~]# journalctl -f -u display-manager
-- Boot c40b5ac653964c2bb8bb530d43ce187c --
Mar 21 15:43:39 nas systemd[1]: Starting X11 Server...
Mar 21 15:43:39 nas systemd[1]: Started X11 Server.
Mar 21 15:43:47 nas sddm[2496]: Initializing...
Mar 21 15:43:47 nas sddm[2496]: Starting...
Mar 21 15:43:47 nas sddm[2496]: Logind interface found
```
problem appears to be back on nixos-unstable?

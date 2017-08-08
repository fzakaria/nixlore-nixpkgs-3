From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] GNOME: 3.22 -> 3.24
Date: Tue, 08 Aug 2017 21:21:30 +0000
Message-ID: <26879.c321085386@nixpkgs.nixlore.dev>
In-Reply-To: <26879@nixpkgs.nixlore.dev>
References: <26879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26879#issuecomment-321085386
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this branch GDM no longer starts with the following messages in `sudo journalctl -f -u display-manager.service  -n 2000`:


```Aug 08 22:15:53 nixos systemd[1]: Stopped X11 Server.
Aug 08 22:15:53 nixos systemd[1]: Starting X11 Server...
Aug 08 22:15:53 nixos systemd[1]: Started X11 Server.
Aug 08 22:15:53 nixos gdm[6708]: GdmDisplay: display lasted 0.505423 seconds
Aug 08 22:15:53 nixos gdm[6708]: Child process -6717 was already dead.
Aug 08 22:15:53 nixos gdm[6708]: Child process 6713 was already dead.
Aug 08 22:15:53 nixos gdm[6708]: Unable to kill session worker process
Aug 08 22:15:54 nixos gdm[6708]: Child process -6734 was already dead.
Aug 08 22:15:54 nixos gdm[6708]: Child process 6730 was already dead.
Aug 08 22:15:54 nixos gdm[6708]: Unable to kill session worker process
Aug 08 22:15:54 nixos gdm[6708]: GdmDisplay: display lasted 0.629898 seconds
```

Edit: Same issue as @jtojnar found.

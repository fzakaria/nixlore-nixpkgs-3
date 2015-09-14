From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Mon, 14 Sep 2015 08:17:27 +0000
Message-ID: <9821.c139994306@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139994306
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the "remote" system now (it's a desktop machine at work). The only network config I have is `networking.hostName = "i7pc-nixos"`. In other words, I use DHCP. (On the other system I've had this issue with, on nixos-14.12 about a 6 - 12 months ago, I used static IP address and disabled firewall.)

I don't see anything alarming in the journal (I can post the whole thing if necessary), but I find it interesting that even though the output of "nixos-rebuild switch -Q" didn't mention networking, the journal has this:

```
Sep 12 13:39:42 i7pc-nixos sudo[10166]: bfo : TTY=pts/3 ; PWD=/home/bfo/work/fara ; USER=root ; COMMAND=/run/current-system/sw/bin/nixos-rebuild switch -Q
...
Sep 12 13:39:46 i7pc-nixos nixos[10186]: switching to system configuration /nix/store/lgwal2xmx9wh0pa8c6y2b8n7zlc6ds19-nixos-15.09.295.f9799e7
...
Sep 12 13:39:46 i7pc-nixos systemd[1]: Stopping All Network Interfaces.
Sep 12 13:39:46 i7pc-nixos systemd[1]: Stopped target All Network Interfaces.
...
Sep 12 13:39:48 i7pc-nixos systemd[1]: Starting All Network Interfaces.
Sep 12 13:39:48 i7pc-nixos systemd[1]: Reached target All Network Interfaces.
```

I just learned that because I haven't configured the firewall, pings are not allowed (doh!). Further, my colleagues can ssh to my machine (all on local network, no VPN). So maybe the problem is at the other end. I'm confused.

From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Tue, 27 Feb 2018 08:36:28 +0000
Message-ID: <34902.c368787243@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-368787243
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a first step could be having an option when doing a `nixos-rebuild` that enables rollback unless confirmed by the user afterwards. This is especially useful when ssh access is lost after a bad rebuild. Also, this rollback should be reboot persistent (i.e. rollback after reboot if confirmation is not given).

To be clearer, this could be a scenario like this:
```
nixos-rebuild switch --auto-rollback-in 5m
reboot # optionnal
nixos-rollback --abort
```
Such features exists in the Cisco iOS software:
```
configure terminal revert time idle 5 ! rollback if no command is entered during 5 minutes => e.g. ssh access is lost
<configure commands>
exit
configure confirm ! confirm modifications (abort rollback)
```

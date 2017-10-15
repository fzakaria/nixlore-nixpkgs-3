From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Sun, 15 Oct 2017 09:53:38 +0000
Message-ID: <21439.c336699550@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-336699550
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I use `boot` ATM. We did narrow this down to `systemd-logind` restarting, and in current master we have 
```
    systemd.services.systemd-logind.restartIfChanged = false;
    systemd.services.systemd-logind.stopIfChanged = false;
```

If you are still experiencing this it's probably a new problem. Can you find anything in the logs that would point to the reason for restarting?

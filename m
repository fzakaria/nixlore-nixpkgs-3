From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sun, 17 Jun 2018 00:54:59 +0000
Message-ID: <42075.c397847402@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397847402
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is how winetricks ended up wiping my home folder last time.
![img](https://media.discordapp.net/attachments/288951868082749441/457707496879030284/unknown.png)
![image](https://user-images.githubusercontent.com/6174343/41503672-67f8480e-71a7-11e8-8332-e7a025e87b3b.png)
Seems to want to wipe /tmp without checking what it actually put in there.

Ignoring that potentially breaking issue, Lutris also seems to be missing `/usr/sbin/fuser`, which is part of the `psmisc` package, but it doesn't seem to actually install to /usr/sbin...

```ERROR    2018-06-17 01:01:28,080 [system]:No executable found in ['/usr/sbin/fuser', '/home/demo/.local/share/lutris/runners/wine/staging-3.9-x86_64/bin/wine']```

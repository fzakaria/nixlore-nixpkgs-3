From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Wed, 14 Sep 2016 07:11:51 +0000
Message-ID: <15005.c246925878@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-246925878
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround for me:

```
sudo modprobe snd_hda_intel
```

Just doing that is enough, no need to restart the session. The boot is still way too long though (more than 2 minutes whereas it's less than 30 seconds without VirtualBox installed).

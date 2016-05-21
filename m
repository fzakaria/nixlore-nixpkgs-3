From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Sat, 21 May 2016 10:47:23 +0000
Message-ID: <15005.c220771179@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-220771179
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can add this to the boot.kernelModules array and it should fix the problem (and the `dell_led`). I think the issue is the `/etc/modules-load.d/nixos.conf` load order:

```
kvm-intel
vboxdrv
vboxnetadp
vboxnetflt
ipv6
cpufreq_ondemand
loop
atkbd
ppp_mppe
nf_conntrack_ftp
tun
snd_pcm_oss
```

From: "edwintorok" <edwintorok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.19.62 unusable
Date: Tue, 30 Jul 2019 21:13:33 +0000
Message-ID: <65569.c516598162@nixpkgs.nixlore.dev>
In-Reply-To: <65569@nixpkgs.nixlore.dev>
References: <65569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65569#issuecomment-516598162
X-GitHub-Login: edwintorok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have gotten the version of the kernel wrong in this report because I am not able to reproduce it anymore, although it was very clearly reproducible 2 times in a row on Sunday. Looking at `last` the version I was running:

```
edwin    tty7         :0               Sun Jul 28 10:34 - 00:24  (13:49)
reboot   system boot  4.19.60-hardened Sun Jul 28 10:34 - 21:07 (1+10:32)

edwin    tty7         :0               Sun Jul 28 10:19 - crash  (00:14)
reboot   system boot  4.19.61-hardened Sun Jul 28 10:19 - 21:07 (1+10:47)

edwin    tty7         :0               Sun Jul 28 10:12 - crash  (00:06)
reboot   system boot  4.19.61-hardened Sun Jul 28 10:11 - 21:07 (1+10:55)

edwin    tty7         :0               Sat Jul 27 16:43 - 23:37  (06:54)
reboot   system boot  4.19.60-hardened Sat Jul 27 16:43 - 23:37  (06:54)
```

Looking in /boot/loader/entries the kernel must've been this, will try to reproduce with that:
```
nixos-generation-137.conf:version Generation 137 NixOS 19.03.173198.aeeb30a3b29, Linux Kernel 4.19.61-hardened, Built on 2019-07-28
```

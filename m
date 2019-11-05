From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 05 Nov 2019 23:35:31 +0000
Message-ID: <72401.c550072389@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-550072389
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah you're right about `systemd.volatile=overlay`. That will indeed work.
I will think about the copytoram stuff a bit more. The benefit of copytoram is that you can remove the ISO after bootup. which you can't do with `systemd.volatile=overlay`

After reading the git history of @Lassulus I now better understand the purpose of `findiso`. It's used to implement this feature: https://www.supergrubdisk.org/wiki/Loopback.cfg

I think in systemd initrd it can be implemented using the following kernel params, if `iso_path ` is an absolute path to the ISO file. 

```
root=${iso_path} rootflags=lo rootfstype=iso9660
```

From what I understand from https://www.supergrubdisk.org/wiki/Loopback.cfg the `iso_path` should be an absolute path to `/boot` (which is already mounted in the initrd), so I'm a bit confused why we're mounting each and every device in `blkid` to find the ISO file in question. What is the reason for that @Lassulus ? Is that actually the expected behaviour? To me it sounds sane to limit the scope of this feature to iso images that reside on the /boot partition

If the search behaviour is desired, then we should keep the shell script around for finding the ISO image and then mounting it as a systemd oneshot service perhaps.

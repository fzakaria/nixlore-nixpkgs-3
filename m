From: "bjeanes" <bjeanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Mon, 01 Apr 2019 23:10:10 +0000
Message-ID: <7132.c478779530@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-478779530
X-GitHub-Login: bjeanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I was able to change the label with:

```
sudo mlabel -i /dev/rdisk2s2 ::"NIXOS_ISO  "
```

However, I still get the same mounting error after booting into it, so it didn't seem to have the desired effect. `/dev/rdisk2s2` was the only partition or device identifier that it would accept). Adding `-s` to print the identifier after removing and re-inserting the media confirms that the label was applied. I also tried applying a label with and without the trailing whitespace to reach 11 chars.

Nonetheless, I still get `mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory`.

*EDIT*: This is with `nixos-graphical-18.09.2456.43ba99fa035-x86_64-linux.iso`, FYI. I am also seeing #5829, but I can get some output by going to rEFInd option, then booting from there, which is what is landing me here.

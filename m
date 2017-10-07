From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Sat, 07 Oct 2017 15:02:32 +0000
Message-ID: <30192.c334941188@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-334941188
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the zfs module there is a check:

```
inInitrd = any (fs: fs == "zfs") config.boot.initrd.supportedFilesystems;
```

which enables grub support.
So the only way this could fail, if only `/boot` is on zfs but not required for the actual system/initrd. 
However `dezgeg` proposal would be more precise.

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuid-wrapper activationScript is not atomic
Date: Thu, 01 Sep 2016 10:02:34 +0000
Message-ID: <18124.c244033963@nixpkgs.nixlore.dev>
In-Reply-To: <18124@nixpkgs.nixlore.dev>
References: <18124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18124#issuecomment-244033963
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @shlevy so this was failing because it's ready a tmpfs upon install:

```
nixos/modules/installer/tools/nixos-install.sh:mount -t tmpfs -o "mode=0755" none $mountPoint/var/setuid-wrappers
```

So, if we want `/var/setuid-wrappers/` to be a tmpfs and a symlink that won't work.

My proposal would be to make `/var/setuid-wrappers/` a tmpfs and move conents to `/var/setuid-wrappers/bin` which could then be a symlink. This would be a backwards incompatible change, but we can fix it in nixpkgs and document it. 

Thoughts?

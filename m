From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not apply UID/GID change when mutableUsers = false
Date: Mon, 20 Dec 2021 19:53:33 +0000
Message-ID: <12170.c998224222@nixpkgs.nixlore.dev>
In-Reply-To: <12170@nixpkgs.nixlore.dev>
References: <12170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12170#issuecomment-998224222
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically this?

```
sudo sed -i -e '/^GROUP:/d' /etc/group # Remove generated group entry
sudo find / -gid OLD_GID -exec chgrp NEW_GID {} + # Change GID on existing files
sudo nixos-rebuild switch # Regenerate /etc/group with new GID
```

Verify with `grep ^GROUP: /etc/group`. Works for me.

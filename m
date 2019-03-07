From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Thu, 07 Mar 2019 10:06:18 +0000
Message-ID: <56904.c470464113@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-470464113
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just opened somehow similar issue: https://github.com/NixOS/nixpkgs/issues/57014
(though my X server is starting but freezes right afterwards)

Mine problem was in "removing obsolete xorg.conf" during switching to a new generation:
```
removing obsolete symlink ‘/etc/X11/xkb’...
removing obsolete symlink ‘/etc/X11/xorg.conf’...
```

Can it be that you have the same problem?

Hotfix is to copy the old `xorg.conf` to the new generation.

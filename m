From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: improve kbuildsycoca activation script
Date: Sat, 18 Aug 2018 01:15:25 +0000
Message-ID: <45290.c414021965@nixpkgs.nixlore.dev>
In-Reply-To: <45290@nixpkgs.nixlore.dev>
References: <45290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45290#issuecomment-414021965
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, at boot, I saw errors like this for each user:

```
Aug 14 22:29:27 alpha stage-2-init: Cannot execute /run/current-system/sw/bin/bash
```

Now I'm getting errors like this for each user:

```
Aug 17 21:03:45 alpha stage-2-init: Error: could not determine $DISPLAY.
Aug 17 21:03:45 alpha stage-2-init: "applications.menu"  not found in  ()
```

... but I'm not sure we even really want/need to do this step at boot?

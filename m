From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Thu, 22 Feb 2018 23:09:53 +0000
Message-ID: <34957.c367854514@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-367854514
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to implement this, but ran into difficulties. I'm running the syncthing module as a user, configured like this:

```
services.syncthing = {
    enable = true;
    useInotify = true;
    user = "timo";
};
```

Which means that the config file from my home directory is used. So we can't count on the config file being global. I think to correctly locate the config we'd pretty much have to implement the whole xdg logic.

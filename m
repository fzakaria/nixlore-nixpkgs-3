From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Tue, 09 Jun 2020 16:53:13 +0000
Message-ID: <86212.c641439705@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-641439705
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same issue @M-Gregoire , I think so because the artifacts are the same: a weird band in the corner just like in your screenshots.
> I used the workaround of pinning mesa to an older version, the latest I know it's working: the latest commit of release-19.09.
> It's a bit radical so I'll let you know if I have issues with it but for now it's working for me.
> 
> This is what I put in nixpkgs, switched and rebooted:
> 
> ```
>   hardware.opengl.package = (import (pkgs.fetchzip {
>       name = "old-nixpkgs";
>       url = "https://github.com/NixOS/nixpkgs/archive/0a11634a29c1c9ffe7bfa08fc234fef2ee978dbb.tar.gz";
>      sha256 = "0vj5k3djn1wlwabzff1kiiy3vs60qzzqgzjbaiwqxacbvlrci10y";
>   }) {}).mesa.drivers;
> ```

Thank you so much! This works perfectly :tada: 
I'm not sure why it didn't worked when I tried multiple version of mesa in my older posts but I'm so relieved this finally works. I was getting a bit desperate of not having any readable menu!

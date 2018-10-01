From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost fiber: compile error stray '\357' in program
Date: Mon, 01 Oct 2018 06:11:52 +0000
Message-ID: <47537.c425799384@nixpkgs.nixlore.dev>
In-Reply-To: <47537@nixpkgs.nixlore.dev>
References: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-425799384
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
head -c 32 context_spmc_queue.hpp | od -xc -
0000000    bbef    0abf    2f2f    2020    2020    2020    2020    2020
        357 273 277  \n   /   /
0000020    6f43    7970    6972    6867    2074    6c4f    7669    7265
          C   o   p   y   r   i   g   h   t       O   l   i   v   e   r
0000040
```

So this source file starts with a UTF-8 byte order mark, which is turned into the broken `feff` during the build. 

> Nix sed modification turns it to the visible 'feff'

Do you know which part of the nix expression does that?

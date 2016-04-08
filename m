From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 11.2.202.577 -> 11.2.202.616
Date: Fri, 08 Apr 2016 14:35:01 +0000
Message-ID: <14535.c207454977@nixpkgs.nixlore.dev>
In-Reply-To: <14535@nixpkgs.nixlore.dev>
References: <14535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14535#issuecomment-207454977
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[del]
We cannot build `flashplayer-standalone-debugger` unless debug is enabled. Fixed bc5b43480dab8128c15490a8c359d3ff8ca00f61. Now we can build them:

```
nix-build -I nixpkgs=~/src/nixpkgs -A flashplayer-standalone &&
nix-build -I nixpkgs=~/src/nixpkgs -A flashplayer-standalone-debugger
```

[/del]

[edit] I missed the cleanup d45ac41. [/edit]

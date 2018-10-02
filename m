From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Tue, 02 Oct 2018 12:12:36 +0000
Message-ID: <47608.c426250122@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-426250122
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Thanks a lot for your response. Why would the script not be "very good"? 

The version below assumes a bit more (the non-free configuration bit), for example. So, if someone can still fix that, then the below would work on *all* systems. 

I wrote the following (and that gives me a working Zoom): 

```
#!/bin/sh

version=18.09

src=$HOME/src
name=nixpkgs-channels-zoom
zoom=$src/$name
mkdir -p "$src" &&
cd "$src" &&

if [ ! -e "$zoom" ]; then
  git clone https://github.com/NixOS/nixpkgs-channels.git "$name" 
else
  (cd "$zoom" && git pull)
fi &&
cd "$zoom" &&
git checkout nixos-"$version" &&
./pkgs/applications/networking/instant-messengers/zoom-us/update.sh &&
nix-env -if . -A zoom-us &&
"${HOME}"/.nix-profile/bin/zoom-us "$@"
```

A version which wouldn't actually install anything (probably via nix-shell) would even be better.

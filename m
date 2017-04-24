From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Mon, 24 Apr 2017 10:13:35 +0000
Message-ID: <15353.c296605812@nixpkgs.nixlore.dev>
In-Reply-To: <15353@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#issuecomment-296605812
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai: Just added a comment explaining the apply function. `coercedTo` on the other hand seems to be undocumented right now (at least I can't find it, maybe @abbradar can?), but it basically works like this:

The first argument is the type that needs to be coerced into the type specified by the third argument, the second argument is the actual coercion function which takes the former type as its argument and returns the final type.

Here I'm using it to convert plain strings into the submodule for `xrandrOptions`.

From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Fri, 20 Jul 2018 20:34:03 +0000
Message-ID: <43852.c406719401@nixpkgs.nixlore.dev>
In-Reply-To: <43852@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#issuecomment-406719401
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the current format is (intentionally) a subset of the systemd.time format and in principle it shouldn't be too tricky to expand to the full format (as far as it is demonstrated in the man page). But looking at the systemd code it does seem like it supports things like "5.5s 0.5ms" which makes things more complicated… For my own purposes a subset of the systemd format is sufficient.

Another difficulty I'm facing is that I would like to be able to pretty print the duration. I.e., I'd like to have
```nix
toString (parse "150h") == "6d 6h"
```
but this is a bit tricky without having a remainder operator 😕

Also I wish there were some convenient way to convert from a Nix float value to an int value.

From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Sat, 28 Nov 2015 19:42:06 +0000
Message-ID: <11301.c160331660@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160331660
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would put the themes in an entirely different file next to `default.nix` and just add a totally generic input called `extraThemes` (which should just be a path, then copied over by the nix expression). That allows the user to `.override` whatever themes they want, without writing any nix.

The dwarfFortress expression is already complicated enough - let's not make it more complicated by hardcoding themes.

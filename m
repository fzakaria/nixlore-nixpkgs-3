From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Sat, 26 Dec 2020 18:35:12 +0000
Message-ID: <55678.c751383946@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-751383946
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, i didn't read carefully enough.

I found the issue. There was `allowUnfreePredicate` in a second file. When i remove the lines (not needed anymore), the error disappears.

https://github.com/davidak/nixos-config/blob/974fb2df09410ff025f815d77e0c1f8af675fb07/profiles/personal.nix#L14-L20

So this issue is resolved for me.

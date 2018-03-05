From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Mon, 05 Mar 2018 05:15:59 +0000
Message-ID: <36268.c370312144@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370312144
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe nixos-rebuild should do something like this: [...]

I must say I don't much like the idea that one wouldn't be able to **build** 18.03 systems with nix-1.11 (default in 17.09), as that affects also machines _other_ than the one you're about to switch.  We could add `preferLocalBuild` to your plan, but even so the approach still seems fragile.  We would better ensure reliable updates without such hacks, at least from recent 17.09 to first 18.03.

Maybe it would be okay if this "incompatible" build failed with a message telling what to do?  I guess we don't know any way around the ISO problem with nix-1.11, right?

From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Fri, 01 Mar 2019 15:31:35 +0000
Message-ID: <55656.c468704088@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-468704088
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a couple things on my machine, and I think I might be just as confused. I looked at the override syntax again https://nixos.org/nixpkgs/manual/#sec-overrides and it sort of looks like I have a weird hybrid of `override` and `overrideAttrs` and I probably mean to use `overrideAttrs`. (Still learning nix)

So I switched to `overrideAttrs` with the same RHS and in that case it did install `libguestfs` which was very confusing. The good news was it actually succeeded this time.

So I ran:
```
nix-store --query --tree $(nix-store -qd $(which vagrant))
```
Which listed `libguestfs` as a build-time dependency.

Switching back to the syntax I provided above and rebuilding didn't show it as a dependency so I maybe fell backwards into a solution. I'm really not sure why it's not working for you, maybe this info helps you figure it out though. Also I'm not sure what fixed the `libguestfs` build because #56448 hasn't been merged yet. Maybe it was a QEMU update?

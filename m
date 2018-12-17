From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu driver failed to initialize
Date: Mon, 17 Dec 2018 14:45:55 +0000
Message-ID: <52430.c447870104@nixpkgs.nixlore.dev>
In-Reply-To: <52430@nixpkgs.nixlore.dev>
References: <52430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52430#issuecomment-447870104
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rolled back nix-channel and `amdgpu` driver works. So now `/etc/nixos` are fully identical for working and broken configurations. The difference is nix channels generation. The previous generation works, but not latest.

```
# nix-env -p /nix/var/nix/profiles/per-user/root/channels --list-generations
   1   2018-11-25 18:45:20
   2   2018-11-25 21:05:03
   3   2018-11-27 16:09:11
   4   2018-11-27 16:21:43
   5   2018-12-06 01:55:17
   6   2018-12-07 17:49:25   (current)
   7   2018-12-15 20:10:26
```

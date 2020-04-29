From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cachix: fails to build on master blocking nixpkgs-unstable
Date: Wed, 29 Apr 2020 02:49:09 +0000
Message-ID: <86263.c620962331@nixpkgs.nixlore.dev>
In-Reply-To: <86263@nixpkgs.nixlore.dev>
References: <86263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86263#issuecomment-620962331
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I tried building `cachix` (and `servant-client`) locally with the following command:

```console
$ cd /some/path/to/nixpkgs
$ nix-build -A cachix
...
/nix/store/d1qv22mbccvaiczvmmccr5cqwn30ymxz-cachix-0.3.7
```

It looks like it succeeded building.  This is on commit b7f80f00ef.

I'm not sure why Hydra would be having a problem with this.  Looking through the output of the build of `servant-client`, I don't see anything particularly strange (both my local build and https://hydra.nixos.org/build/117846655/nixlog/1).

Here's what I suggest we do about this:

- Try restarting the build on Hydra.  @worldofpeace Could you do this?  I don't think I have permission.
- If restarting the build fails, we can probably just disable the tests for `servant-client`, since it appears that is where it is hanging.
- We could also remove `cachix` from the list of required jobs, but I'm pretty sure @domenkozar wants it there.

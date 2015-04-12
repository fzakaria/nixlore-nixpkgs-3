From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng lens fails to build
Date: Sun, 12 Apr 2015 11:25:11 +0000
Message-ID: <7331.c92038489@nixpkgs.nixlore.dev>
In-Reply-To: <7331@nixpkgs.nixlore.dev>
References: <7331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7331#issuecomment-92038489
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been fixed a while ago. The channel doesn't have that fix yet, though. In the current version of `master`, the build works fine:

```
$ nix-env -f ~/src/nixpkgs -iA haskellngPackages.cabal2nix
installing ‘cabal2nix-20150318’
these paths will be fetched (0.00 MiB download, 6.45 MiB unpacked):
  /nix/store/wm87c9zybvh1hflap67fqqlqqv4zr8qy-cabal2nix-20150318
fetching path ‘/nix/store/wm87c9zybvh1hflap67fqqlqqv4zr8qy-cabal2nix-20150318’...

*** Downloading ‘http://hydra.cryp.to/nar/wm87c9zybvh1hflap67fqqlqqv4zr8qy-cabal2nix-20150318’ to ‘/nix/store/wm87c9zybvh1hflap67fqqlqqv4zr8qy-cabal2nix-20150318’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  741k    0  741k    0     0   543k      0 --:--:--  0:00:01 --:--:--  543k

building path(s) ‘/nix/store/vlwafmwgl41xbc9ybiqi227qi0xriqj3-user-environment’
created 3 symlinks in user environment
```

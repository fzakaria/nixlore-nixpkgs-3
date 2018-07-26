From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix commands randomly giving "error: opening file '[': No such file or directory"
Date: Thu, 26 Jul 2018 19:20:09 +0000
Message-ID: <43796.c408206568@nixpkgs.nixlore.dev>
In-Reply-To: <43796@nixpkgs.nixlore.dev>
References: <43796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43796#issuecomment-408206568
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this issue came up again.  The new AWS instance that I mentioned in the above comment that didn't have the problem started having the problem after awhile.  I'm pretty sure that just about the only thing I did on the instance was edit `/etc/nixos/configuration.nix` and add more items to the `nix.sshServe.keys` list mentioned in the above config block.

I'm not exactly sure what a guaranteed steps to reproduce would be, but add a key, run `nixos-rebuild switch`, wash, rinse repeat a small number of times should do it.

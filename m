From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 25 Jul 2018 14:32:35 +0000
Message-ID: <41340.c407775664@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-407775664
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Thanks for trying to build it on your machine.  That is good to hear that it is working for you.

I was able to get it working on my machine as well.

I was running `stack build --nix` using the system-wide-installed `stack`.  I thought this would re-exec the `stack` defined in `buildStackProject`, and use that to actually build the project.  This turned out to not be the case.

Instead, I just ran `nix-shell` with the `shell.nix` file linked above, and then from there I ran `stack build`.  That appears to work.

Thanks!

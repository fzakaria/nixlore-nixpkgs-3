From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Tue, 19 Sep 2017 09:56:38 +0000
Message-ID: <2878.c330490467@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-330490467
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Not exactly for people interested in running NixOS (systemd etc. etc.) in a docker container but as a reference for using nix-related technology from inside a docker container, sorry for cross-posting.

I slightly reenacted my efforts and found @LnL7 
The [nix-docker](https://github.com/LnL7/nix-docker#readme) explains enough to get you started. Just sayin' you can do lots of nice things already (tested on a Windows 7 machine as docker host - Docker Toolbox):

- I got an instant nix-shell with dependencies for a certain ghc version of the haskell time package - i. e. for interactive development `docker@default:~$ docker run --rm -it lnl7/nix nix-shell -p "haskell.packages.gh
c821.ghcWithPackages (pkgs: [pkgs.time])"` (see [i. e. this article](http://alpmestan.com/posts/2017-09-06-quick-haskell-hacking-with-nix.html) and especially [the nixpkgs manual](https://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure) as well
- I got a nix-repl for testing out [nix expressions](http://funops.co/nix-cookbook/nix-by-example/) as the readme promised (yes it is &lt;nixpkgs&gt; literally)
- the possibilities are probably endless depending on what you wanted to achieve there are lots of articles and different approaches i. e. just building some piece of software in a docker container using nix and run it etc.

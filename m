From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Sat, 27 Aug 2016 21:01:08 +0000
Message-ID: <18015.c242940620@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242940620
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An IRC log of our debugging session with @cleverca22: https://botbot.me/freenode/nixos/msg/72053656/

An important point: https://botbot.me/freenode/nixos/msg/72056604/

Summary of ingredients:
- two different amd64 machines
- exact same .drv files for glibc-2.24
- exact same nix-daemon binaries
- one machine has glibc-2.23 (working), another glibc-2.24 (broken)
- sufficiently similar nix.conf files (the `build-sandbox-path` is different though)
  - broken (mine): http://pastebin.com/yQxAsHLN
  - working (cleverca22): http://pastebin.com/buZCDzYT
- exact same command entered: `nix-store -r -vvvv /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv --option binary-caches ""`

Summary of results:
- different amount of derivations built -- 2 (broken) vs. 5 (working)
- the broken build skips mounting the glibc mandated by `build-sandbox-path`

Some data (gist is from cleverca22, further comments with .drv contents are from me):
- https://gist.github.com/cleverca22/4b95a1607269d5450041a13c499ad6f3#gistcomment-1859651

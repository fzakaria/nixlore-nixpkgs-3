From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsay: fix cross
Date: Mon, 03 Dec 2018 23:39:29 +0000
Message-ID: <51488.c443912851@nixpkgs.nixlore.dev>
In-Reply-To: <51488@nixpkgs.nixlore.dev>
References: <51488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51488#issuecomment-443912851
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling gcc from `aarch64-linux` to aarch64 seems to be broken, and `pkgsCross.mingw32.perl` too (not sure if we have issues for these), but…

`x86_64-linux` was able to build `/nix/store/8csj48w56ayf2pz4a2lrclf9pl4pl3jh-cowsay-3.03+dfsg2-aarch64-unknown-linux-gnu`, and it works:

```
 /nix/store/8csj48w56ayf2pz4a2lrclf9pl4pl3jh-cowsay-3.03+dfsg2-aarch64-unknown-linux-gnu/bin/cowthink "Hello Cross"
 _____________ 
( Hello Cross )
 ------------- 
        o   ^__^
         o  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

```

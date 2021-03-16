From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Tue, 16 Mar 2021 09:49:13 +0000
Message-ID: <41340.c800112309@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-800112309
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also bumped into the same error on OSX. Unfortunately it seems that ARG_MAX "values cannot be changed in Mac OS X kernel.". 

```
$ getconf ARG_MAX
262144
```

However, like mentioned in previous posts, the number of arguments or the size of the arguments didn't seem to match the limit. I realised with this post https://unix.stackexchange.com/questions/604066/macosx-number-of-arguments-on-command-line that in fact the environment counts towards this limit. So a large `env | wc` is an aggravating factor.

In my case, my environment was bloated because while I was using `direnv` I also used `nix develop` which is not needed but added another 150K to the `env`.

~~Strangely enough, just as I was exploring that it seemed possible to change some system limits using the `tcsh` shell (?) I reran my build in this shell and it worked...~~ UPDATE: Scratch that, I can't reproduce it.

UPDATE2: What worked was removing nativeBuildInputs from my development shell, which seem to have trimmed the linker's argument list enough to allow me to build.

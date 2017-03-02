From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text tries to use /bin/bash when executing commands for build systems
Date: Thu, 02 Mar 2017 14:01:24 +0000
Message-ID: <12011.c283660658@nixpkgs.nixlore.dev>
In-Reply-To: <12011@nixpkgs.nixlore.dev>
References: <12011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12011#issuecomment-283660658
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix this in on my repo with this commit https://github.com/mogria/nixpkgs/commit/e6dccbcd35bf6fce24e31f209f101a704b0c5dab
(branch https://github.com/mogria/nixpkgs/commits/sublime3-fix-hardcoded-bash)

The derivation builds successfully and replaces the instances of `/bin/bash` with `/usr/bin/env bash`. I opted to use substituteInPlace instead of a patch, because it didn't apply.

Now when I start a build with a simple Makefile like this:
```
all:
	touch made

clean:
	rm made
```

The following error appears in the Sublime-Text console:
```
/usr/bin/env: relocation error: /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/libdl.so.2: symbol _dl_catch_error, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
```

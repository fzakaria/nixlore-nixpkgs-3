From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish shell displays ? instead of Powerline symbols
Date: Wed, 10 Apr 2019 06:50:45 +0000
Message-ID: <54418.c481557620@nixpkgs.nixlore.dev>
In-Reply-To: <54418@nixpkgs.nixlore.dev>
References: <54418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54418#issuecomment-481557620
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue looks a lot like https://github.com/NixOS/nixpkgs/issues/38991, but the [workaround](https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400657551), setting LOCALE_ARCHIVE differently, doesn't seem to work.

New versions of `fish` don't print any information about what the locale gets set to in their debug output, but older ones do. On my affected systems, Fish from nixpkgs 18.03 (2.7.1) prints this output at `--debug-level 2`:
```
$ fish --debug-level 2
<2> fish: exec_path: '/nix/store/1648ydgjfh5dm6j14wxl08s04ksfn8f3-fish-2.7.1/bin/fish'
<2> fish: determine_config_directory_paths() results:
paths.data: /nix/store/1648ydgjfh5dm6j14wxl08s04ksfn8f3-fish-2.7.1/share/fish
paths.sysconf: /nix/store/1648ydgjfh5dm6j14wxl08s04ksfn8f3-fish-2.7.1/etc/fish
paths.doc: /nix/store/1648ydgjfh5dm6j14wxl08s04ksfn8f3-fish-2.7.1/share/doc/fish
paths.bin: /nix/store/1648ydgjfh5dm6j14wxl08s04ksfn8f3-fish-2.7.1/bin
<2> fish: locale var LANG='en_US.UTF-8'
<2> fish: locale var LANGUAGE=''
<2> fish: locale var LC_ALL=''
<2> fish: locale var LC_ADDRESS=''
<2> fish: locale var LC_COLLATE=''
<2> fish: locale var LC_CTYPE=''
<2> fish: locale var LC_IDENTIFICATION=''
<2> fish: locale var LC_MEASUREMENT=''
<2> fish: locale var LC_MESSAGES=''
<2> fish: locale var LC_MONETARY=''
<2> fish: locale var LC_NAME=''
<2> fish: locale var LC_NUMERIC=''
<2> fish: locale var LC_PAPER=''
<2> fish: locale var LC_TELEPHONE=''
<2> fish: locale var LC_TIME=''
<2> fish: init_locale() setlocale(): '(null)'
```
So I guess there's a problem with the locale information `fish` is getting from `glibc`, but it's not the archive version incompatibility crap, because the glibc versions on my NixOS system (which doesn't exhibit this issue) and on my Ubuntu system (which does) are the same. :-\

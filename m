From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cassandra: Argument list too long
Date: Fri, 07 Jun 2019 14:05:49 +0000
Message-ID: <62765.c499898049@nixpkgs.nixlore.dev>
In-Reply-To: <62765@nixpkgs.nixlore.dev>
References: <62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62765#issuecomment-499898049
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat `which cassandra`
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}'/nix/store/jhah1057vq9d6j6jqzq0yhhlc6fybdj6-gcc-7.4.0-lib/lib'
export PATH='/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin:/nix/store/c4l5g4mhw64mffgfsfa535b1lyvvy30n-getopt-1.1.6/bin:/nix/store/3p2qamd2c4gh6icx9mvx3yy9mrqgqljn-gawk-4.2.1/bin:/nix/store/7zkl77776dhjbb3v50lqb2j137ribiyv-which-2.21/bin:/nix/store/dwdi85496l6xmff0rqlhd56827mki5qd-openjdk-8u212-ga-jre/bin:/nix/store/lvqp39d4hx776nkw3a0qfnvvjmnj49hc-procps-3.3.15/bin'${PATH:+':'}$PATH
export JAVA_HOME='/nix/store/dwdi85496l6xmff0rqlhd56827mki5qd-openjdk-8u212-ga-jre'
exec "/nix/store/97gl5mlbfj91n1b64bp5lngnp8cig13n-cassandra-3.11.3/bin/cassandra"  "${extraFlagsArray[@]}" "$@"
```

So probably `"${extraFlagsArray[@]}" "$@"` is really long? How could I debug that?

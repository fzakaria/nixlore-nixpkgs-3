From: "kvaster" <kvaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cassandra: Argument list too long
Date: Sat, 08 Jun 2019 14:22:25 +0000
Message-ID: <62765.c500127917@nixpkgs.nixlore.dev>
In-Reply-To: <62765@nixpkgs.nixlore.dev>
References: <62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62765#issuecomment-500127917
X-GitHub-Login: kvaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm newbie to nixos - getting to it right now.
I'm getting error:
```
/nix/store/yfzm8n98rya154alaid27c3f4mdljbzh-cassandra-3.11.3/bin/cassandra: line 5: /nix/store/yfzm8n98rya154alaid27c3f4mdljbzh-cassandra-3.11.3/bin/cassandra: Argument list too long
```

And content of this file:
```
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}'/nix/store/jhah1057vq9d6j6jqzq0yhhlc6fybdj6-gcc-7.4.0-lib/lib'
export PATH='/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin:/nix/store/f0arr116wr3nd50isay5rfk1dfywaxl8-getopt-1.1.6/bin:/nix/store/3p2qamd2c4gh6icx9mvx3yy9mrqgqljn-gawk-4.2.1/bin:/nix/store/c297h7c49pbqklw8l3cr5n52lbydv5xq-which-2.21/bin:/nix/store/76w4dc60kql8v8bvmfxq41j7vyl9qhia-openjdk-8u212-ga-jre/bin:/nix/store/lv1ba8dhrlz9nx61ad5ki2bc76gxwjyi-procps-3.3.15/bin'${PATH:+':'}$PATH
export JAVA_HOME='/nix/store/76w4dc60kql8v8bvmfxq41j7vyl9qhia-openjdk-8u212-ga-jre'
exec "/nix/store/yfzm8n98rya154alaid27c3f4mdljbzh-cassandra-3.11.3/bin/cassandra"  "${extraFlagsArray[@]}" "$@"
```

It seems that argument is too long cause script is calling itself - deep recursion.

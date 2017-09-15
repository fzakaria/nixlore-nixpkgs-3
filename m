From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enchant fails to find aspellWithDicts dictionaries
Date: Fri, 15 Sep 2017 17:07:14 +0000
Message-ID: <29429.c329841576@nixpkgs.nixlore.dev>
In-Reply-To: <29429@nixpkgs.nixlore.dev>
References: <29429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29429#issuecomment-329841576
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the aspell wrapper:

~~~
[michi@nixos:~]$ cat `which aspell`
#! /nix/store/li1r4j6526vy84f8qg1ydfryp55xxxh1-bash-4.4-p12/bin/bash -e
export ASPELL_CONF="dict-dir /nix/store/kzjdfd015f6sf4bxlbvf229013lznchq-aspell-dicts/lib/aspell"
exec "/nix/store/qhb8mq3cl1r6w5pvsr8p9zawkwl538bn-aspell-0.60.6.1/bin/aspell"  "${extraFlagsArray[@]}" "$@"
~~~

With the system-wide export of ASPELL_CONF, enchant works fine:

~~~
export ASPELL_CONF="dict-dir /nix/store/kzjdfd015f6sf4bxlbvf229013lznchq-aspell-dicts/lib/aspell"
enchant test.txt
~~~

So the problem seems to be that the wrapper only fixes the issue for the `aspell` binary, but not for any other application that uses the aspell API directly.

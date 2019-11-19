From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Tue, 19 Nov 2019 18:33:40 +0000
Message-ID: <57566.c555646016@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-555646016
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the purpose of the `127.0.1.1 $hostname` line? The sources I've found states the line is added to fix a quirk in gnome.

FWIW Pop OS (a gnome desktop) contains a line of the pattern:

~~~
127.0.1.1	$hostname.localdomain	$hostname
~~~

The `gnome3` test in nixos still succeeds with `127.0.1.1` removed. Tho that doesn't cover enough of gnome to hit whatever quirk that may require this.

Perhaps related to `systemd-resolver` shenanigans?

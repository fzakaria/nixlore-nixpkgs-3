From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The configuration.nix man page requires very wide terminals
Date: Fri, 26 Feb 2016 12:14:10 +0000
Message-ID: <4538.c189250765@nixpkgs.nixlore.dev>
In-Reply-To: <4538@nixpkgs.nixlore.dev>
References: <4538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4538#issuecomment-189250765
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the warnings like this:

``` console
$ nroff -mandoc /run/current-system/sw/share/man/man5/configuration.nix >/dev/null
/run/current-system/sw/share/man/man5/configuration.nix.5:1206: warning [p 13, 7.7i]: can't break line
...
```

The [workaround mentioned above](https://gist.github.com/4z3/afac172c65d8775153c4) adds `-Wbreak` to man's nroff command line, which mutes that warning. I'm not sure muting warnings should be the default for NixOS (or nixpkgs's man) because the cause still exists (i.e. lines couldn't be wrapped). Instead, maybe the manpage generation can be tuned.

From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Fri, 22 Sep 2017 15:09:33 +0000
Message-ID: <13653.c331474329@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-331474329
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roman My solution for now, which may be an OK way to do this: 


I have the following script, `nix-env-dynamic.sh`:

```bash
#!/bin/bash

export JAVA_HOME=$(readlink -e $(type -p javac) | sed  -e 's/\/bin\/javac//g')
export IDEA_JDK=/usr/lib/jvm/zulu-8-amd64
ln -sfT $JAVA_HOME $ENVSDIR/JDK
```

A couple of extra lines there to make intellij happy - first to give it its own JVM that works well with it, and second, to provide a linked path I can easily fine for the current nix JDK, since IntelliJ doesn't like to use the environment's `JAVA_HOME` to find JDKs.

I have a docker container running nix/nixpkgs that has its entrypoint do some configuration to `.bashrc`; the related part for this is shown next, but I assume most aren't using docker, so just add it to your `.bashrc` normally in that case (e.g. `source $HOME/workspace/nix-env-dynamic.sh`)

```bash
SET_DYNAMIC_ENV="source $HOME/workspace/nix-env-dynamic.sh"
grep -q -F "${SET_DYNAMIC_ENV}" $HOME/.bashrc || printf "\n$SET_DYNAMIC_ENV\n" >> $HOME/.bashrc
```

That said, I'd like to do as little bash/perl programming as possible - I suspect you can relate ;). So, I still think it might be nice for Nix to handle this at some level.

From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cvs login on HighSierra gives Illegal instruction: 4
Date: Sun, 18 Mar 2018 17:34:48 +0000
Message-ID: <36532.c374020604@nixpkgs.nixlore.dev>
In-Reply-To: <36532@nixpkgs.nixlore.dev>
References: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-374020604
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce the above but also see a variation:
```
$ nix-build -A cvs --option build-use-substitutes false
$ /result/bin/cvs status
[1]    47872 illegal hardware instruction  ./result/bin/cvs status
```

Works:
- `cvs --help-commands`
- `cvs pserver`
- `cvs server`

Fails:

- all other cvs commands
   `47872 illegal hardware instruction`

I'm on 10.13.3 as well. Ran into `Illegal instruction 4` when trying to build `qt5.qtwebkit` as part of #36834:

On 0a3902b40b36d2cc8db88b5d949c92e13c86e1fd
```
$ nix-build -A qt5.qtwebkit
...
make[2]: *** [Makefile.ANGLE.DerivedSources:421: generated/glslang_tab.h] Illegal instruction: 4
make[2]: *** [Makefile.ANGLE.DerivedSources:428: generated/ExpressionParser_tab.h] Illegal instruction: 4
```

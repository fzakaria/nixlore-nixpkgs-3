From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 03:17:08 +0000
Message-ID: <53599.c452161194@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#issuecomment-452161194
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I've never heard of `format = other`. What does it do?

I just did a quick experiment and by adding `enableParallelBuilding = true;` to `hello`, the build flags changed from
```
build flags: SHELL=/nix/store/gayzik3jx16rpc64czk5cy5s953431s6-bash-4.4-p23/bin/bash
```
to
```
build flags: -j4 -l4 SHELL=/nix/store/gayzik3jx16rpc64czk5cy5s953431s6-bash-4.4-p23/bin/bash
```
which is pretty much what I'm going for.

Do you mean that it doesn't enable package level parallelism?

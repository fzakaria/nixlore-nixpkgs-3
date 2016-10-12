From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 12 Oct 2016 15:37:28 +0000
Message-ID: <4998.c253249789@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-253249789
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see this in Nixpkgs very much now for yet another reason: it would remove need for (at least make a way to) removing `/bin/sh` from `build-sandbox-paths`. At work we use CentOS on production servers but Nix is becoming more common to handle packaging. Unfortunately, you can't use `build-use-sandbox` now on non-NixOS without _manually_ specifying path to Bash and all its dependencies in the Nix store, like this:

```
build-use-sandbox = true
build-sandbox-paths =  /bin/sh=/nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46/bin/bash /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
```

Specifying this by hand is unacceptable -- this would break after any more or less big Nixpgks update. If I understand correctly, we have two sources of this impurity:

```
1. Various build scripts that call `/bin/sh` -- those should be patched, like we already do for `/usr/bin/env`;
2. This exact issue.
```

Am I correct in my understanding? If yes, what do you think we can do with this? @edolstra also named another way to solve this: by using static-linked Bash. I'm not sure which is better, but doing nothing seems to create a big hindrance on the way of Nix adoption on non-NixOS systems (again, that is only if my understanding about `/bin/sh` usage is correct).

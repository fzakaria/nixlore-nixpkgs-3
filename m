From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Mon, 05 Feb 2018 18:08:18 +0000
Message-ID: <34387.c363169775@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-363169775
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay "later" was now: The actual error is

```
[git-2.11.0] ./generate-cmdlist.sh: line 32: syntax error: you disabled math support for $((arith)) syntax
```

Which seems reasonable, since `generate-cmdlist.sh` has the shebang `/bin/sh` (before patching) and as far as I know `$(( ))` syntax is not supported by `sh`. But why is that error only appearing now, and why only for hydras build?

Does anybody know more about how `sh` is handled in `nix`? Probably `bash` in compatibility mode?

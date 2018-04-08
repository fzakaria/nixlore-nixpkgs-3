From: "fkorotkov" <fkorotkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktemp from coreutils doesn't work on darwin
Date: Sun, 08 Apr 2018 13:39:19 +0000
Message-ID: <38578.c379551400@nixpkgs.nixlore.dev>
In-Reply-To: <38578@nixpkgs.nixlore.dev>
References: <38578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38578#issuecomment-379551400
X-GitHub-Login: fkorotkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer wow! Thank you for pointing to `darwin.shell_cmds`. Last question is how to exclude `coreutils` from `$PATH` in `nix-shell` since:

```
nix-shell --packages darwin.shell_cmds --run "echo \$PATH"
```

shows that `coreutils` comes first and therefore hides `shell_cmds` 😅

BTW thank you so much for your help! I've just started learning Nix and you help is priceless. 🙏

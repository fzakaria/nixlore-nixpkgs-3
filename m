From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us segfaults at startup
Date: Thu, 02 May 2019 20:29:58 +0000
Message-ID: <60784.c488821405@nixpkgs.nixlore.dev>
In-Reply-To: <60784@nixpkgs.nixlore.dev>
References: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784#issuecomment-488821405
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a test meant to check whether my environment variables were the problem here:

```
nix run --ignore-environment -k DISPLAY -k XDG_RUNTIME_DIR -k XAUTHORITY -k LD_LIBRARY_PATH -f channel:nixpkgs-unstable zoom-us -c zoom-us
```
the `--ignore-environment` tells nix to ignore all my environment variables, while keeping only the one designated with the `-k` option, the `-f` flag specifies the channel, and `-c` the command that we invoke (the `-c` flag can be chained).

This command worked for me, so actually the problem was something in my environment variables.
I'll see if the problem is the same you mentioned in your comment, @flokli, but I don't think I'll try the suggested workaround (removing my ~/.nix-profile and ~/.nix-defexpr folder) because the above command a better solution.

Thanks for the help @matthewbauer and @flokli!

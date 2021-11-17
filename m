From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 17 Nov 2021 15:53:54 +0000
Message-ID: <9415.c971713947@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-971713947
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had success adapting @edahlgren's solution from https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-494960213. [Here's the first working copy](https://github.com/TASEmulators/BizHawk/blob/abd6324ca4741b95c8e2a07b0bdcacae8ec2f596/default.nix#L124-L151).
When the non-NixOS flag is enabled, my program's wrapper script is wrapped in another script which creates links in `.local/state/<myapp>` *at runtime* (not during `nix-build`). This dir is then saved to an env. var so the inner wrapper can add it to `LD_LIBRARY_PATH`.
The list of libraries on line 138 was trial-and-error, as they're loaded by a third-party library via P/Invoke (= `dlopen`).
I have not actually tried it on NixOS, only Nix in Manjaro.

edit: Fedora and Linux Mint too. Also the current master is a bit cleaner :)

edit 2023-11: Just finished a huge rewrite ([source tree](https://github.com/TASEmulators/BizHawk/tree/dada959cfa9ef7cc44b5c873c3f6d0ec0f2bcaff))—domain-specific things aside, I've tested it on NixOS (since I now use that), all the `~/.local/state` and hacks for non-NixOS have been [replaced with nixGL](https://github.com/TASEmulators/BizHawk/blob/dada959cfa9ef7cc44b5c873c3f6d0ec0f2bcaff/Dist/launch-scripts.nix#L111), and there's a custom `shell.nix` which [properly handles building and running](https://github.com/TASEmulators/BizHawk/blob/dada959cfa9ef7cc44b5c873c3f6d0ec0f2bcaff/shell.nix#L24-L27). (There are still TODOs, such as adding a Flake, but I don't expect problems with that.)
nixGL has "just worked" every time I've used it, so I'm content in moving on from this thread. I believe @ mentions here will still notify me, but if not, find me elsewhere and I'll be happy to answer questions about my Nix exprs.

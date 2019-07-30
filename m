From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-review wip" fails intermittently
Date: Tue, 30 Jul 2019 22:25:48 +0000
Message-ID: <65459.c516619167@nixpkgs.nixlore.dev>
In-Reply-To: <65459@nixpkgs.nixlore.dev>
References: <65459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65459#issuecomment-516619167
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Mic92, thanks for following up here. IIRC, I had committed all my changes to the branch I was working on as I was following the advice in the pull request template which says:

> Tested compilation of all pkgs that depend on this change using nix-shell -p nix-review --run "nix-review wip"

I imagine that needs updating to `nix-review rev HEAD`.

I tried `nix-shell -p nix-review --run "nix-review rev HEAD"` on one of my old branches and I'm still getting intermitent failures. It's almost like it toggles between a failed run and a successful one. This time the exception was a little different: "error: cannot lock ref 'refs/nix-review/0': unable to resolve reference 'refs/nix-review/0'". On a second run the output ends with:

```
Nothing changed
No packages were successfully build, skip nix-shell
$ git worktree prune
```

On a third run I got the exception/error: "fatal: Needed a single revision". The fourth run looked okay, with output the same as the 2nd run.

I'm new to contributing to `nixpkgs` so I'm not really sure what the appropriate output of `nix-review` should be. I haven't had the time to raise this upstream yet. I ran `nix-info` again:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173116.f4fcdac99fa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173116.f4fcdac99fa"`
 - channels(steshaw): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/home/steshaw/.nix-defexpr/channels/nixpkgs

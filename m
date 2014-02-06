From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount /nix/store in /tmp/nix/store by default, make nix closures deployable without root
Date: Thu, 06 Feb 2014 11:46:24 +0000
Message-ID: <1605.c34315710@nixpkgs.nixlore.dev>
In-Reply-To: <1605@nixpkgs.nixlore.dev>
References: <1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1605#issuecomment-34315710
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you would have to copy on every reboot on systems where you don't have
root, but i don't see this as a major problem, it's only solution for
binary deployments.

I will look-up how LD_PRELOAD preforms, but as far as i know you would have
to wrap every binary with LD_PRELOAD hack, because you could allways have a
problem that something ovrrrides LD_PRELOAD.

And patching stuff after it gets build it's even more ugly.
On Feb 6, 2014 12:26 PM, "Vladimír Čunát" notifications@github.com wrote:

> Thanks for explaining more clearly / in detail at NixOS/nix#16 (comment)https://github.com/NixOS/nix/issues/16#issuecomment-34300515.
> I was being dull a bit, but now I'm fairly sure I understand you. Biggest
> issues I see:
> - Even much greater breaking of FHS and similar standards than now.
> - Non-nixos: if /tmp and $HOME (i.e. the temporary and persistent
>   storages of nix store) are on different partitions, then there is a
>   problem. Note that it's by no way uncommon setup. If just symlinking didn't
>   cause issues, it could be OK, but I fear that many programs do things like
>   symlink expansion. Otherwise one has to copy the whole nix store,
>   potentially on every reboot...
> 
> Can you elaborate on experiences with fakechroot?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1605#issuecomment-34314314
> .

From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Fri, 05 Jun 2015 12:59:08 +0000
Message-ID: <8160.c109284829@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-109284829
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, it would probably be best to create a temporary profile
with only the new nix config which gets removed after build. Then
nix-daemon is configured correctly and it's easy to make the step optional
for @vcunat's use case.

On Fri, Jun 5, 2015, 1:09 PM Vladimír Čunát notifications@github.com
wrote:

> Nixos-rebuild certainly first builds new nix and then uses the result to
> evaluate the system (by default). That's fine. However, consider that nixos-rebuild
> build might be building system meant for a different machine, so many of
> nix.conf options might be plainly wrong. (It's not a typical case, I
> admit, perhaps except for nixops users.)
> 
> For nixos-rebuild_switch_ it would be safe, I think (and test/boot, too).
> We might add an option to force it with nixos-rebuild build as well, just
> as we have --no-build-nix.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-109259522.

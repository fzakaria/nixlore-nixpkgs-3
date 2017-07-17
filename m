From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add system.copySystemNixpkgs nixos option
Date: Mon, 17 Jul 2017 13:58:32 +0000
Message-ID: <27313.c315763584@nixpkgs.nixlore.dev>
In-Reply-To: <27313@nixpkgs.nixlore.dev>
References: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313#issuecomment-315763584
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed response!

>  It has the same problem as system.copySystemConfiguration, namely, it's incomplete - it doesn't necessarily capture all Nix inputs, so it doesn't ensure reproducibility.

Yes, this is right. But is it actually common to have nix inputs outside of the nixpkgs repo? I think that for most users, this setting would be fine. 

> And worse than system.copySystemConfiguration, it's rather expensive (and terms of I/O and disk space) because of the full Nixpkgs copy. Every nixos-rebuild needs to read the entire Nixpkgs tree.

Also right. In my experience, this hasn't been such a big problem, other steps during nixos-rebuild often take much longer (and I have been using this code snippet in my nixpkgs revision since a long time already).  Additionally, this is setting defaults to `false`, so the cost is opt-in.

> Also, it doesn't provide a straightforward way to revert to or modify the snapshotted configuration. You would have to manually copy /run/current-system/nixpkgs, make it writable etc. And since .git is discarded, you can't easily figure out what revision this copy is.

I don't understand, why would it be necessary to make it writable? You'd have to find the system profile, but you don't need to copy it since you can just do `nixos-rebuild -I nixpkgs=/path/to/old-system/nixpkgs`. In some cases, you don't even need to find the old profile manually: you can just activate the old profile (for example, by booting the old system).

> My ideal solution would be to have nixos-rebuild use Nix's restricted evaluation mode to ensure that all Nix inputs are known and recorded. I.e.:

But is this actually feasible right now? It sounds like a lot more work, for a benefits in a corner case (perhaps it is more common to have additional inputs in large organizations? I only use NixOS on my laptops at home I've never needed any other input except my configuration + nixpkgs). 

Even with restricted eval, it seems like Nix doesn't have proper support for evaluation stages. So you'd probably have to do the restricted eval multiple times to discover all inputs.

And, even if it is feasible, what bad happens if we introduce this *optional* setting? Are you just saying that there should be a bigger warning that it won't capture everything? Or do you think that if we merge this, there will be less incentive to work on a better solution? Or is it because of backwards compatibility concerns (perhaps we can design this in a forward-compatible way then?)?

I'm happy to remove this option again should a better option arise. Personally, I'm using this right now, and it works well for me. Also, looks like a few others already liked this, so what harm would be caused by introducing this option? If we always wait for the perfect solution, we will never get a solution.

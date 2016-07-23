From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated hostapd to v2.5
Date: Sat, 23 Jul 2016 21:54:07 +0000
Message-ID: <17164.c234742644@nixpkgs.nixlore.dev>
In-Reply-To: <17164@nixpkgs.nixlore.dev>
References: <17164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17164#issuecomment-234742644
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, thanks for the kind introduction! I will follow these guidelines for my future submissions. Thanks also for the heads-up about licensing -- I am happy with MIT, but hadn't actually considered from this perspective.

Haha, thanks @garbas. I do indeed promise to do it right the next time.

Out of interest, I was intending on working through all the checkboxes, but I had trouble with the sandbox one: Adding `nix.useSandbox` to my configuration.nix appeared to be correct (if only because I first added `nix.useChroot` as suggested, and nixos-rebuild complained that that was deprecated). However, since the package was already in my store, it wouldn't rebuild hostapd even if I 'uninstalled' it first.

I tried `nix-collect-garbage --delete-old` after removing hostapd from my `environment.systemPackages`, but it still didn't seem to get rid of it. What did I miss here?

I don't suppose it's too important; I'll just keep `nix.useSandbox` there going forward. Still, everything I can learn helps my understanding...

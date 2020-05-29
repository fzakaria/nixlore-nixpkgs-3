From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Fri, 29 May 2020 13:19:40 +0000
Message-ID: <88946.c635968232@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-635968232
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current merge strategy can silently lead to undesired results.

For example, `hardened-config.nix` defines `INET_DIAG = no # Has been used for heap based attacks in the past` but `common-config.nix` defines `INET_DIAG = yes` so as far as I can tell, the hardened config is ending up with the wrong result.

Furthermore, even if we fix this instance, there's nothing guaranteeing that if in the future someone adds another config option to `common-config.nix` that it won't silently modify the config in `hardened-config.nix`.
 
I would be in favor of removing the `mergeAnswer` function and just use the default merge strategy that makes sure all options whose values have the highest priority have been defined with the same value. This would make sure that different kernel configs in nixpkgs don't conflict with each other and end up with the wrong result such as what's happening with INET_DIAG above.

We can further recommend that the user always uses `mkForce` in their config to reduce the chance that their config gets broken when someone adds a new option to `common-config.nix`.

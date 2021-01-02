From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Sat, 02 Jan 2021 22:21:19 +0000
Message-ID: <50342.c753537170@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-753537170
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well… I've been unable to reproduce the problem listed in the top post on current master, with either of:
```
sudo nix-build -I nixpkgs=. --option restrict-eval true nixos/release.nix -A tests.env           
sudo nix-build -I nixpkgs=. --option restrict-eval true nixos/release.nix -A nixosTests.opensmtpd
```

As such, I guess this has been done again by someone in the meantime while I had completely forgotten about this PR, and I'll close this.

If the original issue wasn't actually closed in the meantime, feel free to poke me and/or reopen this as a custom PR, it looks like it doesn't have too many merge conflicts even nowadays 2 years after the initial opening, so hopefully it'll stay easily un-merge-conflict-able! :)

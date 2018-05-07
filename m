From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanup all-packages.nix
Date: Mon, 07 May 2018 18:08:48 +0000
Message-ID: <40047.c387152797@nixpkgs.nixlore.dev>
In-Reply-To: <40047@nixpkgs.nixlore.dev>
References: <40047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40047#issuecomment-387152797
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no benefit in `{ gtk, ...}: ...` that has to be immediately overriden with `gtk = gtk3` in `all-packages.nix`.

I think in practice we do use versioned arguments a lot in Nixpkgs. I still think the original policy is good, just hard to enforce. The point is that we don't want new packages to use old dependencies & when they do it should be extremely obvious. For instance, if someone added a package that needs ```gtk2```, it would be very easy to hide within the Nixpkgs tree if it just did ```{gtk2, ...}: ...``` vs. actually having to pass ```callPackage { gtk = gtk2; }``` where it can be very easily found when we end up removing gtk2. It's more useful for maintainers than the initial package author.

> Or, worse, but very common, `{ supportWhatever ? false }` immediately overriden with `supportWhatever = true` in `all-packages.nix`. The former just wastes space, the latter is also super-confusing.

Those are definitely bad  & confusing. Ideally we would just have one or the other- either provide the default argument in ```callPackage``` or provide it as a default in the package's Nix expression. I prefer the former but also realize it would make all-packages.nix even bigger without any obvious benefit (besides maybe discoverability).

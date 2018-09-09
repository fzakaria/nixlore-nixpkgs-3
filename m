From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Sun, 09 Sep 2018 08:57:27 +0000
Message-ID: <38991.c419700899@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419700899
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that might be an option for me and anyone reading this issue, but there will be people affected by the upgrade.

That said, I don't think people who are on non-nixos are affected, as they do not have 2 channels: one for root using nixos-rebuild , one for user using nix-env. When everything upgrades to the new glibc there shouldn't be a problem.

`config.glibc.installLocales = true` is a good suggestion. If that was on by default people wouldn't be affected by the upgrade. It does seem in line with Nix's promise to be reproducible (not rely on runtime for this case).

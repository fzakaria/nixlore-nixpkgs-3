From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Emacs configuration
Date: Mon, 11 Jul 2016 19:20:11 +0000
Message-ID: <13217.c231836656@nixpkgs.nixlore.dev>
In-Reply-To: <13217@nixpkgs.nixlore.dev>
References: <13217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13217#issuecomment-231836656
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separating the Emacs description from the nix configuration has a number of advantages:
- it is easier to describe in the documentation (if you don't do that, you have to explain 2 ways of creating the Emacs configuration, one for nixos and one for non-nixos). By separating in a dedicated file, the documentation can focus on the Emacs description
- it permits to move the Emacs description in a public place (e.g., a public git repository) even if configuration.nix is kept private (e.g., because it contains passwords). The Emacs description can even be moved in the `.emacs.d` git repository if the user has one, thus raising the Nix awareness across the world (this is [what I do](https://github.com/DamienCassou/emacs.d)). There are people looking at other's `.emacs.d` repositories to learn tricks and they may be tempted to install Nix on their non-NixOS distribution just as a way to get a fully ready Emacs (that's why there is a beginner-friendly tutorial at the beginning of the nix file I put in my repo)
- it keeps the nix/nixos configuration cleaner (if many Emacs packages are added to the configuration, the Emacs configuration becomes quite long: e.g., mine is a hundred lines long).

I agree there are disadvantages as well. Feel free to adapt my text if you think having everything in one nix file is more important than above advantages (don't worry, I'm ok with both solutions :-)).

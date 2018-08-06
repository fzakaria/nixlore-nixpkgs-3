From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Mon, 06 Aug 2018 16:37:11 +0000
Message-ID: <43282.c410770432@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410770432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah looking good now! Only thing that would be nice is some docs, documenting `$out/share/zsh/{themes,site-functions,plugins}`: What each of them is for, what the directories should look like. Currently only `$out/share/zsh/site-functions` is a "known" (but not documented?) convention, probably due to `make install`s populating that dir.

Adding docs should prevent anybody else trying to define some directory as a convention for themes/plugins. I think this may be the reason we currently need to support multiple of those for completions: https://github.com/NixOS/nixpkgs/blob/a2f499e21df9aa447e6a7af2be030a58447f877f/nixos/modules/programs/zsh/zsh.nix#L157-L160 (or it might be because there already were multiple conventions for the make installs)

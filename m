From: "Provessor" <Provessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lookup hunspell dictionaries in XDG_DATA_DIRS
Date: Sun, 11 Aug 2019 08:58:04 +0000
Message-ID: <65349.c520211891@nixpkgs.nixlore.dev>
In-Reply-To: <65349@nixpkgs.nixlore.dev>
References: <65349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65349#issuecomment-520211891
X-GitHub-Login: Provessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and works as intended on NixOS and removes the need to set $DICPATH or $DICTIONARY for hunspell to find the installed dictionaries on my machine.

> aspell uses NIX_PROFILES, which has a similar effect, but less standardized than XDG_DATA_DIRS

Using $NIX_PROFILE may be slightly better to match aspell, or alter the patch so it will use both and not be reliant on XDG. Or even only check in the Nix specific directories (i.e. ~/.nix-profile/share/hunspell, etc.).

Commit ed060975c51d93d295983753213c176893809681 is not properly documented. It's some slight QoL improvements, unrelated to the purpose of this PR and mostly useless.

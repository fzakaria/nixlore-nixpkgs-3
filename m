From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge container configurations correctly.
Date: Wed, 10 Aug 2016 10:07:05 +0000
Message-ID: <17365.c238823130@nixpkgs.nixlore.dev>
In-Reply-To: <17365@nixpkgs.nixlore.dev>
References: <17365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17365#issuecomment-238823130
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this :)

> This arises because `config.containers.<name>.config` has no type, and the merge defaults to a dumb `//` of the two attributes sets.

I understand the current code and the code present before that, still the `config` attribute should not be an option within the submodule option definitions, as `config` is already part of the module system.

Identically, using `eval-config.nix` should not be necessary as this is already part of the `types.submodule` option type.

Thus, I think the proper solution would be to remove the `config` option from the submodule.

All, it seems that the `.config` is used as a short-cut for the `.system.build.toplevel`, in which case a new option might be needed.

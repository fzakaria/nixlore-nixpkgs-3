From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tool "nixos-typecheck" that can check an option declaration to:
Date: Wed, 16 Mar 2016 22:18:34 +0000
Message-ID: <13607.c197581531@nixpkgs.nixlore.dev>
In-Reply-To: <13607@nixpkgs.nixlore.dev>
References: <13607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13607#issuecomment-197581531
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, basically nixos provide a `config` attribute and an `options` attributes, The `config` attribute is what we are used to see as argument of modules, but the `options` attributes is the meta aspect of it, and allow us to pull all the definitions / declarations of the options, and give extra information about them.

What I suggesting, is that yoiu modify options under the `options` attributes, such that they expose all the information which is needed for an external tool, as we do today for `nixos-option` tool, which mostly read the `options` attribute to collect the location of the definitions and the declarations.

This change should not be intrusive, as they will only collect information, and should require only minimal changes to modules.nix file (no more that 10 lines of changes).

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Sat, 04 Aug 2018 00:39:27 +0000
Message-ID: <44107.c410408564@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-410408564
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could have mentioned me here... Seriously, can we get the mention bot back? This is not the first time something I find useful is reverted and I get "notified" only by a broken evaluation after a rebase.

Motivation behind 095fe5b43def40279a243e663c662b02caac5318:

- `system` namespace is overloaded, I think having those under `nixos` makes the manual easier to read;
- while `defaultChannel` is IMO kinda okay on the top level semantically, `stateVersion` IMO is not: `stateVersion` is a very `nixos`-specific thing; `slnos`, for instance, does monoidal services and they have their own monoidal way to do versioning; when using `nixos` modules in `slnos` it makes sense to clearly separate those;
- note however, that the only use of `defaultChannel` in `nixos` tree (in `shells.nix`) is `nixos`-specific too (neither `slnos`, nor `nixops`, strictly speaking, use `nixos-rebuild`);

hence that patch.

I'd liked this to go even further: `system.copySystemConfiguration` to be moved under `system.nixos` too, `system.nixos` to become simply `nixos` and `system.autoUpdate` to become `service.nixosAutoUpdate` or something, this way `system` namespace would've become, literally, "a namespace for very low-level system things", not a mashup it is now.

But if you're like "meh, who cares about composing nixos with obscure projects and keeping the option namespaces structured", then fine, I can just revert the revert in SLNOS =/, but I think that at the very least 095fe5b43def40279a243e663c662b02caac5318 was not "a useless rename".

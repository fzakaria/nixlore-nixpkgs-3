From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add configuration assertions
Date: Mon, 15 Apr 2019 15:22:44 +0000
Message-ID: <59517.c483297551@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517#issuecomment-483297551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, using `mkForce` would work, but it's still weird to have to explicitly `mkForce {}` if you didn't set this option in your own configuration to get rid of an assertion failure.

> Well it makes perfect sense with the concept of priorities, but this isn't used in the less module, right?

Oh you're right, the module doesn't use priorities as I thought it would:
https://github.com/NixOS/nixpkgs/blob/c7997510ae9598ef5ace4aa87564a651b64c3246/nixos/modules/programs/less.nix#L9-L11

Usually you'd implement this by using `configFile = mkDefault generatedConfigFile`, then you wouldn't need `nullOr` in its type, and people could `nixos-option ..configFile` to see what the config file is in any case. (I also just noticed that this module uses `builtins.readFile` on the `configFile`, which is bad because it disallows config files that depend on derivations)

> I have to admit that I don't understand why we should save 4 options that are potentially helpful, especially for beginners :)

In addition to the first point (which should be enough reason on its own), I don't think we should have this because these priority overrides are all over the place in NixOS, and we can't guard against them all (well we could, but that would be a pain). If we had something builtin in the module system to warn us (not error out at least) that would be better (but then again, we have no way to turn off warnings, and you sometimes want to override other options without getting a warning).

Here's some more examples of options overriding other options: `systemd.sevices.<name>.serviceConfig.ExecStart` overrides `systemd.services.<name>.script` (and there's many more of such in systemd), many `configFile`/`passwordFile` options, `environment.etc.<name>.source` overrides `environment.etc.<name>.text`, `programs.bash.shellAliases` overrides `environment.shellAliases`, and more.

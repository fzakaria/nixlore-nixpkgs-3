From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -iA nixos.pinentry_qt5` installs `pinentry` instead of pinentry_qt5
Date: Sun, 26 Apr 2020 13:28:20 +0000
Message-ID: <85712.c619549778@nixpkgs.nixlore.dev>
In-Reply-To: <85712@nixpkgs.nixlore.dev>
References: <85712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85712#issuecomment-619549778
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't use `nix-env` for this purpose.

> expected behaviour: installing of pinentry_qt5 should install pinentry_qt5 and not pinentry

The derivation name doesn't change with what flavor is used, that could be an enhancement.

Here's the note in 20.03:

> GnuPG is now built without support for a graphical passphrase entry by default. Please enable the gpg-agent user service via the NixOS option programs.gnupg.agent.enable. Note that upstream recommends using gpg-agent and will spawn a gpg-agent on the first invocation of GnuPG anyway.

What wasn't mentioned was the pinentry flavors were renamed. (pinentryFlavor was also introduced in 20.03). I think documentation on how to use gnupg-agent in nixos is needed.

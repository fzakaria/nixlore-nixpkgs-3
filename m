From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Fri, 20 Sep 2019 15:33:13 +0000
Message-ID: <69153.c533602987@nixpkgs.nixlore.dev>
In-Reply-To: <69153@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#issuecomment-533602987
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the same source code as `pythonPackages.trezor_agent` do you mind integrating it from there and while at it, make the trezor-agent as the same way?

Thanks for the feedback and pointer to the existing [pythonPackages.trezor_agent](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/trezor_agent/default.nix), which I somehow didn't notice, @mmahut! As you say, that package uses the same https://github.com/romanz/trezor-agent source code as is used in this PR in the `ledger_agent`.

I'll rephrase your suggestion to make sure I understood; is the aim to have a `pythonPackages.trezor_agent` define a single python package, that can be referenced in three top-level packages as follows?

- `pkgs/applications/misc/ledgeragent`
- `pkgs/applications/misc/trezoragent`
- `pkgs/applications/misc/keepkeyagent`

I don't have Trezor or Keepkey devices accessible right now, so I can't fully test those changes, but if that's what you were suggesting I can make that change and we can hold off on merging until we can test the change fully.

Also, do you (and/or @np?) want to be added as a maintainer to these top-level packages? (I'm fine not being a maintainer too btw, depending on your preference, just put myself there in this PR to get things started.)

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Thu, 29 Aug 2019 14:09:26 +0000
Message-ID: <49534.c526202526@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-526202526
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir seems to have recently removed the renaming rule in question https://github.com/NixOS/nixpkgs/commit/1f03f6fc43a6f71b8204adf6cd02fb3685261add#diff-c1c886b16586c62e53e0d38c07f9bb6d and lets the `kernel` rename the network instead

This means we can just ship `${udev}/lib/udev/rules.d/80-net-setup-link.rules` and stuff should work. I'll go create a PR.


Also shipping `${pkgs.systemd}/lib/systemd/network/99-default.link`  will not hurt
as the `NamePolicy` will check whether the `kernel` did the renaming already:
```
NamePolicy=keep kernel database onboard slot path
MACAddressPolicy=persistent
```

Conclusion:   network renaming now works both with and without `networkd` enabled.

We can freely include the `${udev}/lib/udev/rules.d/80-net-setup-link.rules` rule to fix @Mic92 's issue

And we can include these network rules in our `systemd` module for making `systemd-nspawn` networking work as expected (and later use that as a base to get rid of scripted networking inside `nixos-container`)
```
${pkgs.systemd}/lib/systemd/network/80-container-host0.network
${pkgs.systemd}/lib/systemd/network/80-container-ve.network
${pkgs.systemd}/lib/systemd/network/80-container-vz.network
${pkgs.systemd}/lib/systemd/network/99-default.link
```
and be done with it and everything should work as far as I can see.

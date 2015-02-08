From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source does not have "forcing" effect
Date: Sun, 08 Feb 2015 21:29:12 +0000
Message-ID: <6161.c73433005@nixpkgs.nixlore.dev>
In-Reply-To: <6161@nixpkgs.nixlore.dev>
References: <6161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6161#issuecomment-73433005
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on nixos-version 14.12.374.61adf9e (Caterpillar).

My full config is here[1], but I don't think my other settings are relevant.

If I add
```
  # /etc/hosts was the first file I found and its content is irrelevant for this test :-)
  environment.etc."ssl/certs/ca-bundle.crt".source = lib.mkForce "/etc/hosts";
```
I get
```
$ nixos-rebuild build
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/03sb9cxrqi24zsh84gqjln7f69ki9nwy-etc.drv
  /nix/store/q8lnh5031yqivrj4af3nbqghwvgcz90p-nixos-14.12.374.61adf9e.drv
building path(s) ‘/nix/store/979fja3n3bgmrxkg3wgjypvvv729h2cz-etc’
duplicate entry ssl/certs/ca-bundle.crt -> /nix/store/axlmi5nry426xzq62v62j75v9rdv74za-cacert-20140715/etc/ca-bundle.crt
mismatched duplicate entry /etc/hosts <-> /nix/store/axlmi5nry426xzq62v62j75v9rdv74za-cacert-20140715/etc/ca-bundle.crt
builder for ‘/nix/store/03sb9cxrqi24zsh84gqjln7f69ki9nwy-etc.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/q8lnh5031yqivrj4af3nbqghwvgcz90p-nixos-14.12.374.61adf9e.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/q8lnh5031yqivrj4af3nbqghwvgcz90p-nixos-14.12.374.61adf9e.drv’ failed
```
[1] https://github.com/bjornfor/nixos-config/blob/master/configuration.nix

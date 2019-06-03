From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading the latest bootable Azure image to stable requires stepping, results in broken image
Date: Mon, 03 Jun 2019 05:39:26 +0000
Message-ID: <62228.c498119409@nixpkgs.nixlore.dev>
In-Reply-To: <62228@nixpkgs.nixlore.dev>
References: <62228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62228#issuecomment-498119409
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade to 17.09 takes, the upgrade from there to 19.03 does not.
```bash
$ nix-channel --add https://nixos.org/channels/nixos-17.09 nixos; nix-channel --update; nixos-rebuild switch

$ nix-channel --add https://nixos.org/channels/nixos-19.03 nixos; nix-channel --update; nixos-rebuild switch &> ~/log; cat ~/log | curl -F 'f:1=<-' ix.io
...
http://ix.io/1KMH
```
I've copied that log below. In this time around, I used `16.09->17.09->18.09->19.03`, since I wanted to test the `17.09->19.03` leg specifically, then resorted to `17.09->18.09->19.03`.
```
error: evaluation aborted with the following error message: ‘
This version of Nixpkgs requires Nix >= 2.0, please upgrade:

- If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.

- Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
  upgrade Nix. You may use `nix-env --version' to check which version you have.

- If you installed Nix using the install script (https://nixos.org/nix/install),
  it is safe to upgrade by running it again:

      curl https://nixos.org/nix/install | sh

For more information, please see the NixOS release notes at
https://nixos.org/nixos/manual or locally at
/nix/store/mv6wzf1j7g0avqcxn6ggwbldax3yqkns-nixos-19.03.172786.606306e0eaa/nixos/nixos/doc/manual/release-notes.

If you need further help, see https://nixos.org/nixos/support.html
’
(use ‘--show-trace’ to show detailed location information)
building Nix...
error: evaluation aborted with the following error message: ‘
This version of Nixpkgs requires Nix >= 2.0, please upgrade:

- If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.

- Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
  upgrade Nix. You may use `nix-env --version' to check which version you have.

- If you installed Nix using the install script (https://nixos.org/nix/install),
  it is safe to upgrade by running it again:

      curl https://nixos.org/nix/install | sh

For more information, please see the NixOS release notes at
https://nixos.org/nixos/manual or locally at
/nix/store/mv6wzf1j7g0avqcxn6ggwbldax3yqkns-nixos-19.03.172786.606306e0eaa/nixos/nixos/doc/manual/release-notes.

If you need further help, see https://nixos.org/nixos/support.html
’
(use ‘--show-trace’ to show detailed location information)
error: evaluation aborted with the following error message: ‘
This version of Nixpkgs requires Nix >= 2.0, please upgrade:

- If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.

- Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
  upgrade Nix. You may use `nix-env --version' to check which version you have.

- If you installed Nix using the install script (https://nixos.org/nix/install),
  it is safe to upgrade by running it again:

      curl https://nixos.org/nix/install | sh

For more information, please see the NixOS release notes at
https://nixos.org/nixos/manual or locally at
/nix/store/mv6wzf1j7g0avqcxn6ggwbldax3yqkns-nixos-19.03.172786.606306e0eaa/nixos/nixos/doc/manual/release-notes.

If you need further help, see https://nixos.org/nixos/support.html
’
/tmp/nixos-rebuild.mIgdnA/nix
building the system configuration...
error: evaluation aborted with the following error message: ‘
This version of Nixpkgs requires Nix >= 2.0, please upgrade:

- If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.

- Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
  upgrade Nix. You may use `nix-env --version' to check which version you have.

- If you installed Nix using the install script (https://nixos.org/nix/install),
  it is safe to upgrade by running it again:

      curl https://nixos.org/nix/install | sh

For more information, please see the NixOS release notes at
https://nixos.org/nixos/manual or locally at
/nix/store/mv6wzf1j7g0avqcxn6ggwbldax3yqkns-nixos-19.03.172786.606306e0eaa/nixos/nixos/doc/manual/release-notes.

If you need further help, see https://nixos.org/nixos/support.html
’
(use ‘--show-trace’ to show detailed location information)
```

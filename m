From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsasl doesn't build on Darwin (and previous build seems to have been impure?)
Date: Mon, 05 Nov 2018 16:27:31 +0000
Message-ID: <49790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49790
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since ff0568380baf59e053ab1098f268b38be8bf22db, the Hydra build on gsasl for Darwin is no longer valid, so it has to be rebuilt. But it can't be. That's not too unusual.

But here's where things get more worrying. If I check out the commit before that one in a clean High Sierra VM, but tell Nix not to pull from hydra with `--option substitute false`, it still doesn't build. Troubling…

So, how was the tarball on Hydra built to begin with? Was there a hidden impurity, that is now causing build failures?

### Steps to reproduce

    nix-build -A gsasl --no-out-link '<nixpkgs>'

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(user): `"nixpkgs-19.03pre157646.f129ed25a04"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49790

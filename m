From: "mightymouse2045" <mightymouse2045@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Does not exist error
Date: Mon, 18 Dec 2017 14:02:53 +0000
Message-ID: <32808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32808
X-GitHub-Login: mightymouse2045
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running nix-shell produces 'Does not exist error'

Hi I am trying to build Cardano-sl and it is failing to load the nix-shell with:

#nix-shell
build input /nix/store/q8k7r5zbf03ydrpm7imfzds5b2nmdf0a-zlib-1.2.11-dev "......." /nix/store/15axh70yqanvivgi69ns8sx7cjydqdx3-pkg-config-0.29.2 does not exist

There are quite a few more paths included in the above and they all exist as they should. But no matter what I do, delete and start from scratch, different branch etc, it gives me the same error. 

Is there anyway I can troubleshoot this further to find out what's going on, or hopefully something obvious/easy that anyone knows to work around this?

### Steps to reproduce
Download any package and run 'nix-shell' produces the same result


## Technical details
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/fxkr6d8ps6dd0qiy0c19kdjg96psindz-nix-info
fetching path ‘/nix/store/fxkr6d8ps6dd0qiy0c19kdjg96psindz-nix-info’...

*** Downloading ‘https://cache.nixos.org/nar/1v76qd1lbps54ixpvir7qph3dcq79c8kmwyfa5ngq7g2pg7iv4ls.nar.xz’ to ‘/nix/store/fxkr6d8ps6dd0qiy0c19kdjg96psindz-nix-info’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1644  100  1644    0     0    822      0  0:00:02  0:00:02 --:--:--   679

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.9-300.fc27.x86_64, Fedora, 27 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(gh): `"nixpkgs-18.03pre122585.b212125b541"`
 - nixpkgs: `/home/gh/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32808

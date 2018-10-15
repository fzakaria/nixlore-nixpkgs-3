From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Mon, 15 Oct 2018 19:00:21 +0000
Message-ID: <48158.c429974389@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-429974389
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I think you do need to be a "trusted user" to disable sandbox. You can try it by running:
```
sudo nix --option sandbox false run "(with import <nixpkgs> {}; pkgs.python3.withPackages (ps: [ ps.pytorch ]))"
```
(or adding your user to nix.trustedUsers)

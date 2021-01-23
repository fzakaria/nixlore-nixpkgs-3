From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Sat, 23 Jan 2021 18:40:45 +0000
Message-ID: <78810.c766158634@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-766158634
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make `pkgs.mastodon.override { ... }` work to build forks of Mastodon.

To make this a bit easier, perhaps `update.sh` should create an `override.nix` that's something like this?

```nix
{ mastodon, callPackage }:
mastodon.override {
  version = import ./version.nix;
  srcOverride = callPackage ./source.nix {};
  dependenciesDir = ./.;
}
```

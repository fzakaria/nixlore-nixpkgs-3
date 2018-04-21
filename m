From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub inconsistent hash
Date: Sat, 21 Apr 2018 16:59:49 +0000
Message-ID: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem

I've been struggling to get ```fetchFromGitHub``` to work correctly. It's from [darlinghq/darling](https://github.com/darlinghq/darling). Here is the expression:

```
  src = fetchFromGitHub {
    repo = "darling";
    owner = "darlinghq";
    rev = "d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b";
    sha256 = "1sdl0ysa3yfdvkq0x7vkdl64g7mcfy3qx70saf1d8rnhycbxjgjg";
  };
```

But, [Hydra has reported it's incorrect](https://hydra.nixos.org/build/73006573/nixlog/1) (on a Darwin machine):

```
fixed-output derivation produced path '/nix/store/z9zpz2yqx1ixn4xl1lsrk0f83rvp7srb-source' with sha256 hash '1mkcnzy1cfpwghgvb9pszhy9jy6534y8krw8inwl9fqfd0w019wz' instead of the expected hash '1sdl0ysa3yfdvkq0x7vkdl64g7mcfy3qx70saf1d8rnhycbxjgjg'
```

but then also [reports this](https://hydra.nixos.org/build/72825604/nixlog/1) (on a Linux machine):

```
output path '/nix/store/z9zpz2yqx1ixn4xl1lsrk0f83rvp7srb-source' has r:sha256 hash '1sdl0ysa3yfdvkq0x7vkdl64g7mcfy3qx70saf1d8rnhycbxjgjg' when '1mkcnzy1cfpwghgvb9pszhy9jy6534y8krw8inwl9fqfd0w019wz' was expected
```

## Jobs:
- https://hydra.nixos.org/job/nixpkgs/trunk/darwin.darling.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/darwin.darling.x86_64-darwin

## Attempted fixes

I've gone back and forth between the two with neither working 100% (probably due to cache sharing between Linux/Darwin machines).

85cadf9a9bba36ecd0ebcb000ed09a5ec29769c8
9330ef4df8edc974512f0bf0a730c8362fa56043
6bb3ec8264be35bf68e3b08ab479eb738ef50c2c

I think it has something to do with symlinks in the GitHub repo. Maybe there is some impurity introduced by the filesystem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39308

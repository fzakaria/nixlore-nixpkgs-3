From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Tue, 28 Jul 2020 14:52:11 +0000
Message-ID: <75800.c665087476@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-665087476
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, what is the best way to test this PR in a running NixOS installation on Linux?

Checkout the repo. Install [hub](https://github.com/github/hub). Than do:

```
$ hub checkout https://github.com/NixOS/nixpkgs/pull/75800
```

You can also cherry pick it to master or a release branch (not sure if it applies cleanly though)

```
git checkout release-20.03
hub am https://github.com/NixOS/nixpkgs/pull/75800
```

To install it:

```
nixos-rebuild -I nixpkgs=/path/to/nixpkgs switch
```

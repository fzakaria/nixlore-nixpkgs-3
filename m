From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Fri, 07 Apr 2017 14:56:30 +0000
Message-ID: <24707.c292559572@nixpkgs.nixlore.dev>
In-Reply-To: <24707@nixpkgs.nixlore.dev>
References: <24707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707#issuecomment-292559572
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@awesomefireduck: You could run the installer VM tests, like this (while in the top-level dir of the `nixpkgs` repository):

```sh-session
$ nix-build nixos/tests/installer.nix
```

It would probably also make sense to add a test case to check whether the `configuration.nix` in the store exists and has the same contents as the one in `/etc/nixos`.

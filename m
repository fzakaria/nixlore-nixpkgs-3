From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 15:46:09 +0000
Message-ID: <11279.c159945046@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159945046
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this, build `nixos-rebuild` like this (`configuration.nix` can be an empty config, it is not really used):
```
nix-build '<nixpkgs/nixos>' \
  -I nixpkgs=https://github.com/rickynils/nixpkgs/archive/nixos-rebuild-remote.tar.gz \
  -I nixos-config=./configuration.nix \
  -A config.system.build.nixos-rebuild
```
Then (since `nixos-rebuild` re-execs itself we need to use my branch also when building NixOS):
```
./result/bin/nixos-rebuild \
  -I nixpkgs=https://github.com/rickynils/nixpkgs/archive/nixos-rebuild-remote.tar.gz \
  ...
```

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Allow passing modules in programmatically
Date: Sat, 17 Nov 2018 14:28:03 +0000
Message-ID: <50501.c439621117@nixpkgs.nixlore.dev>
In-Reply-To: <50501@nixpkgs.nixlore.dev>
References: <50501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50501#issuecomment-439621117
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old way:
```nix
import <nixpkgs/nixos> {
  configuration = {
    imports = [ ./base-node.nix ];
    networking.hostName = hostName;
  };
}
```
Your way:
```nix
import <nixpkgs/nixos> {
  configuration = ./base-node.nix;
  modules = [{ networking.hostName = hostName; }];
}
```
Which is the same as:
```nix
import <nixpkgs/nixos> {
  modules = [
    ./base-node.nix
    { networking.hostName = hostName; }
  ];
}
```
So we could get rid of the `configuration` argument entirely. But then we could just change this argument to accept a list of modules as well:
```nix
import <nixpkgs/nixos> {
  configuration = [
    ./base-node.nix
    { networking.hostName = hostName; }
  ];
}
```
But really, that's pretty much the same length as the old way, so this change doesn't seem justified.

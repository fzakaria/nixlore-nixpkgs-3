From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error description for option conflicts
Date: Mon, 27 May 2019 18:10:03 +0000
Message-ID: <15747.c496278399@nixpkgs.nixlore.dev>
In-Reply-To: <15747@nixpkgs.nixlore.dev>
References: <15747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15747#issuecomment-496278399
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes it even don't describe where the issue is, like:
```
error: The unique option `containers.target0.networking.hostName' is defined multiple times, in `<unknown-file>' and `<unknown-file>'.
```
I would consider `<unknown-file>` a bug since Nix should know where the conflict is.

My code:

configuration.nix
```
{ config, pkgs, ... }:

let
  target = import ../gvm-test-target-container/configuration.nix;
in
{
...
  containers = {
    target0 = {
      config = target;
    };
  };
```
../gvm-test-target-container/configuration.nix
```
{ config, lib, pkgs, ... }:

{ boot.isContainer = true;
  networking.hostName = mkDefault "foo";
  networking.useDHCP = false;
  networking.firewall.enable = false;
...
}
```

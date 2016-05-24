From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/build-vms.nix: respect path to access pkgs
Date: Tue, 24 May 2016 13:53:24 +0000
Message-ID: <15659.c221276838@nixpkgs.nixlore.dev>
In-Reply-To: <15659@nixpkgs.nixlore.dev>
References: <15659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15659#issuecomment-221276838
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't appear to be referring to itself, but maybe I have too ideal view of things. It looks to me like _nixos_ is fairly unrelated to packaging, and should probably be it's own stand alone repo and have it's own _&lt;nixos>_ path entry. 

Why this matters to me? If I have private packages that I'm using with nix, and if I want to have stable reproducible VMs across developers regardless of what local channels they are using, I might have a private repo with a default.nix that looks something like this:

```
{ system ? builtins.currentSystem }:
let
  nixpkgRev = "34a7a5ce98b423689bd521cc73e008e78e4c0842";
  nixpkgsUrl = "https://github.com/NixOS/nixpkgs/archive/${nixpkgRev}.tar.gz";
  pkgs = import (fetchTarball nixpkgsUrl) { inherit config system; };

  config = {
    packageOverrides = pkgs: rec {
      ...PRIVATE PACKAGES...
    }
  };
  in pkgs
```

That works fine with every other nix command (as far as I can tell so far), except for _build-vms_ which completely ignores _NIX_PATH_ and mysteriously my packages aren't available.

Is there a better way to maintain private packages or is there a reason doing this should not be supported?

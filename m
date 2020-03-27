From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 27 Mar 2020 12:26:47 +0000
Message-ID: <82920.c604972127@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-604972127
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omgwtflaserguns if you don't mind running the version of NixOS Unstable this PR is based on, you can simply do `nixos-rebuild -I nixpkgs=https://github.com/otevrenamesta/nixpkgs/archive/jitsi-meet.tar.gz switch` using similar configuration as in nixos/tests/jitsi-meet.nix. `nixops create` can also accept `-I` argument like this.

If you want to run this on the stable version then I'm not sure there's easier way than checking out this branch, editing the module to replace e.g. `pkgs.jicofo` with `pkgs.callPackage path/to/jicofo.nix {}` and then putting the module in your `imports = [ ... ];`. Later today I will look into preparing overlay - that would make this significantly easier.

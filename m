From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reserve some uids/gids
Date: Sat, 05 Apr 2014 19:13:50 +0000
Message-ID: <2109.c39648034@nixpkgs.nixlore.dev>
In-Reply-To: <2109@nixpkgs.nixlore.dev>
References: <2109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2109#issuecomment-39648034
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At Zalora we're using something like:

``` nix
{ config, pkgs, ... }:
let
  #!!! When deleting a user, don't reuse uids
  # unless you know what you're doing
  uids = {
    # service name -> small number mapping here
    # e.g. foundationdb = 1;
  };

in {
  options = {
    zalora.daemonUids = pkgs.lib.mkOption {
      description = "uids for zalora daemon users.";
      internal = true;
      type = pkgs.lib.types.attrsOf pkgs.lib.types.int;
    };
  };

  config = {
    zalora.daemonUids = pkgs.lib.mapAttrs (name: value: 1000 - value) uids;
  };
}
```

@edolstra Any thoughts on if there's anything we can do upstream to make this kind of thing nicer? I guess username->uid hashing might help.

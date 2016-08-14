From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source is broken
Date: Sun, 14 Aug 2016 13:44:08 +0000
Message-ID: <17237.c239674304@nixpkgs.nixlore.dev>
In-Reply-To: <17237@nixpkgs.nixlore.dev>
References: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237#issuecomment-239674304
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it might be because environment.etc is a list, rather than an attribute set - so { source = "foo"; text = "bar"; } can be a neighboring element of { source = "foo"; text = "baz"; }

This is correct. `evironment.etc` is a list-or-attribute-set of submodules.  Thus you can use `mkForce` only when all elements are attribute sets.  This implies modifying pulseaudio from  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/pulseaudio.nix#L196-L199 to : 

``` nix
      environment.etc."pulse/client.conf".source = clientConf;
```

Which would give you the ability to do:

``` nix
      environment.etc."pulse/client.conf".source = mkForce myClientConf;
```

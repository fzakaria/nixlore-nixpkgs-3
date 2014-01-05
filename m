From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: new packages ConnMan v1.20 and connman-ui
Date: Sun, 05 Jan 2014 09:26:43 +0000
Message-ID: <1456.c31599932@nixpkgs.nixlore.dev>
In-Reply-To: <1456@nixpkgs.nixlore.dev>
References: <1456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1456#issuecomment-31599932
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inside nixpkgs/lib/modules.nix there is this:

```
  mkOverride = priority: content:
    { _type = "override";
      inherit priority content;
    };

  mkOptionDefault = mkOverride 1001; # priority of option defaults
  mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
  mkForce = mkOverride 50;
  mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
```

I think this is correct then...

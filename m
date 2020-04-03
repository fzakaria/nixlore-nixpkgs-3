From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: mention that dhcpcd stopped giving IPv4 addresses to bridges
Date: Fri, 03 Apr 2020 20:57:48 +0000
Message-ID: <82295.c608654669@nixpkgs.nixlore.dev>
In-Reply-To: <82295@nixpkgs.nixlore.dev>
References: <82295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82295#issuecomment-608654669
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this same setup, and as of my current nixpkgs version of b0c285807d6a9f1b7562ec417c24fa1a30ecc31a it seems to work if you set `networking.useDHCP = false;` as the manpage of configuration.nix suggests.

Currently my configuration is something like this:

```
networking = {
  useDHCP = false;
  networkmanager.enable = false;

  bridges.br0.interfaces = [ "enp4s0" "enp6s0" ];
  interfaces.br0.useDHCP = true;
};
```

And this seems to work fine?  Is this expected, or is there potentially something else different about my configuration that's making this work?

I'm not sure *why* this works, but if it does it seems easier to suggest changing the `networking.useDHCP` setting rather than `networking.dhcpcd.allowInterfaces`.

Edit: Just to be clear, I also experienced this bug after switching to 20.03 and I was also locked out of several machines, but *after* setting `networking.useDHCP = false;` and `interfaces.br0.useDHCP = true;` I started getting IPv4 addresses again.

From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using overlays to change nixos module behaviour
Date: Tue, 11 Sep 2018 21:02:29 +0000
Message-ID: <46464.c420424448@nixpkgs.nixlore.dev>
In-Reply-To: <46464@nixpkgs.nixlore.dev>
References: <46464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46464#issuecomment-420424448
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that you can do this with overlays, but you can disable a config module and import your own variant.

In your case you could copy `nixos/modules/tasks/network-interfaces-systemd.nix` to your nixos directory, make your changes and add this to your config:

```
imports = [ ./network-interfaces-systemd.nix  ];
disabledModules = [ "tasks/network-interfaces-systemd.nix" ];
```

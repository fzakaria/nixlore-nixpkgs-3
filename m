From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recent `_module.args.pkgs` errors over missing `system.slice`
Date: Sun, 19 Aug 2018 15:48:15 +0000
Message-ID: <45308.c414136477@nixpkgs.nixlore.dev>
In-Reply-To: <45308@nixpkgs.nixlore.dev>
References: <45308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45308#issuecomment-414136477
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify: Pinning `nixpkgs` to a specific revision shouldn't cause any problems (at least if the `tested` job passed / it was released to a channel, e.g. `nixos-unstable`). But if I'm not mistaken you're pinning the `pkgs` attribute to a different revision than `<nixpkgs>`. This could cause problems because the system configuration won't necessarily be compatible with the pinned package versions (like in this case).

Also: Doing something like this should normally be fine as well:
```nix
environment.systemPackages = with (import /var/nixos-unstable {}).pkgs; [
  firefox chromium ...
];
```

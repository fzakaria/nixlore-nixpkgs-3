From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Mon, 17 Jun 2019 12:51:50 +0000
Message-ID: <63201.c502669616@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-502669616
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we should avoid ad hoc `extra...` options (since you could add such an option for *any* list-typed option, which is rather ugly). If the issue is that the default search path gets overriden silently when you set a value, the solution is as @jtojnar suggested, i.e. change the default into a definition at regular priority:
```
config = {
  nix.nixPath = [
    "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
    "nixos-config=/etc/nixos/configuration.nix"
    "/nix/var/nix/profiles/per-user/root/channels"
  ];
};
```
Maybe using `mkAfter` to ensure that it doesn't override the user settings.

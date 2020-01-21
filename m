From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Tue, 21 Jan 2020 15:10:20 +0000
Message-ID: <77734.c576725598@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-576725598
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A general problem with NixOS modules that control user-level things is that users can't control it unless they're a super-user: If you want to enable such a service, you need to be able to call `nixos-rebuild switch`.

In contrast, home-manager allows you to do that, because it runs on a per-user basis, with its config file in `~/.config/nixpkgs/home.nix`. And for the people who have single-user systems, they can also [run home-manager as part of NixOS](https://rycee.gitlab.io/home-manager/index.html#sec-install-nixos-module), allowing you to configure home-manager from your `configuration.nix`:

```nix
{
  home-manager.users.alice = {
    services.onedrive.enable = true;
  };
}
```

home-manager is nowadays pretty much the standard way to configure user-level things. Yes it's a third-party tool, but I think we should embrace this, because nixpkgs is really quite big already. Once NixOS/rfcs#42 is finished it will also allow easier usage of third-party Nix code and libraries.

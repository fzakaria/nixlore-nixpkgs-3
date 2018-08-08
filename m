From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Wed, 08 Aug 2018 20:09:40 +0000
Message-ID: <44632.rc208718300@nixpkgs.nixlore.dev>
In-Reply-To: <44632.rc208705675@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev> <44632.rc208705675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#discussion_r208718300
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -0,0 +1,29 @@
> +{ newScope, crossLibcStdenv }: let

I moved `darwin = { ... };` from all-packages to a separate file, I don't think there was a default.nix. Almost every package set points to a `pkgs/top-level/<foo>-packages.nix` so I think that's better for consistency's sake.

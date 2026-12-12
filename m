From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mautrix: unify bridge modules
Date: Sat, 12 Dec 2026 12:44:43 +0000
Message-ID: <581772.rc4898536294@nixpkgs.nixlore.dev>
In-Reply-To: <581772.patch.364bc31f9b39@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev> <581772.patch.364bc31f9b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#discussion_r4898536294
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212124443.5TwRlNpU641e_G55lHRVmwF2oZLPlELCHjxkwmFUWTQ@z>

> diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
> @@ -0,0 +1,64 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  common = import ./common.nix { inherit lib pkgs; };
> +in
> +common.mkBridge {

Has it been considered to have e.g. an "abstract" mautrix module, i.e.
```nix
{
  services.mautrix-bridge.<flavor> = { ... };
}
```
with `flavor` having an assertion to only allow known-good values.

Each of the `mkBridge` things could be an option of this abstract module, i.e.
```nix
{
  services.mautrix-bridge.discord.defaults = { appservice = ... };
}
```
Reasons for this include:

* module-system "native" implementation, you're not inventing some new abstraction layer on top that needs its own documentation section.
* If one bridge needs some new option that is specific to this specific bridge, it's not clear to me how to add it here.

Only maintaining the underlying packages with a homegrown module, so I'm not blocking on this, but I figured I might bring it up anyways since that mechanism you've invented here since a little unorthodox to me.

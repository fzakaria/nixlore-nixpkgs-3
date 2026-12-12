From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mautrix: unify bridge modules
Date: Sat, 12 Dec 2026 13:31:15 +0000
Message-ID: <581772.rc4898696439@nixpkgs.nixlore.dev>
In-Reply-To: <581772.rc4898536294@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev> <581772.rc4898536294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#discussion_r4898696439
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212133115.YMp2h3PP0yOAnQYqbIs_88YRtPfUa9iwNU0jvIFJ0zA@z>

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

We tried something similar earlier in the PR, though not quite the same: services.mautrix.bridges.<name> with a separate type.
The instance name and the bridge flavor were separate because Mautrix-Meta can run multiple instances, and the instance name doesn't necessarily match the network mode.
If `<flavor>` alone identifies a service, there's one service per flavor. We could add an instances.<name> level.
A bridge can also add its own NixOS options without changing common.nix.
For example (available in mautrix.md):
```nix
{
  imports = [ (common.mkBridge bridgeArgs) ];

  options.services.mautrix-whatsapp.enableFullHistorySync =
    lib.mkEnableOption "requesting a full history sync from WhatsApp";

  config.services.mautrix-whatsapp.settings.network.history_sync.request_full_sync =
    lib.mkDefault config.services.mautrix-whatsapp.enableFullHistorySync;
}
```
The current layout was inspired by the Servarr modules, following Mistyttm's earlier suggestion (https://github.com/NixOS/nixpkgs/pull/581772#issuecomment-7238305439): keep one module per service and share the common pieces through a helper.

From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2017-04-11 -> 1.0.5
Date: Tue, 13 Jun 2017 23:05:43 +0000
Message-ID: <26541.rc121818875@nixpkgs.nixlore.dev>
In-Reply-To: <26541.rc121790629@nixpkgs.nixlore.dev>
References: <26541@nixpkgs.nixlore.dev> <26541.rc121790629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26541#discussion_r121818875
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/browserpass.nix b/nixos/modules/programs/browserpass.nix
> @@ -6,21 +6,17 @@ with lib;
> [...]
> -        default = false;
> -        type = types.bool;
> -        description = ''
> -          Whether to install the NativeMessaging configuration for installed browsers.
> -        '';
> -      };
> -    };
> +    programs.browserpass.enable = mkEnableOption "the NativeMessaging configuration for installed browsers.";

@dermetfan unfortunately it doesn't work because Firefox expects the path to the native messaging hosts to be `/usr/{lib,lib64,share}/mozilla/native-messaging-hosts/<name>.json`, see https://wiki.mozilla.org/WebExtensions/Native_Messaging

As far as I can tell the only solution is to patch Firefox to use an environment variable (like `MOZ_PLUGIN_PATH`) or to wrap it in `buildFHSUserEnv`.

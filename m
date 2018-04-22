From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 12:44:23 +0000
Message-ID: <39304.rc183235481@nixpkgs.nixlore.dev>
In-Reply-To: <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183235481
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -50,6 +58,23 @@ in {
> [...]
> +      description = "The port on which to listen.";
> +    };
> +
> +    applyDefaultConfiguration = mkOption {
> +      default = true;
> +      type = types.bool;
> +      description = ''
> +        With this option enabled, we will set a few configuration options for HA based on NixOS configuration (such as time zone) to avoid having to manually specify configuration we already have.

Enabling this option sets a few ...

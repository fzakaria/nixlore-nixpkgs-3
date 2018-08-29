From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 15:04:34 +0000
Message-ID: <45728.rc213715831@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.18d419141df4@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.18d419141df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213715831
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,103 @@
> [...]
> +    };
> +    scripts = mkOption {
> +      description = "Custom scripts to be loaded by the weechat module.";
> +      type = with types; listOf (submodule {
> +        options = {
> +          name = mkOption {
> +            type = str;
> +            description = "Path to the script in the derivation.";

So `name` is actually a path?

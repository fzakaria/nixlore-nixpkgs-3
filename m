From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:41:40 +0000
Message-ID: <49228.rc228766700@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766700
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +            css = builtins.replaceStrings ["\n"] [""] '''
> +              body {
> +                font: 15pt Arial;
> +              }
> +            ''';
> +          }
> +        '';
> +        default = default-config;

The problem with this is that setting *any* value in this option will remove all defaults. Also: is it really required to set these defaults in the NixOS config? If the program sets defaults itself if it can't find the values, then this isn't needed (also has the advantage that we don't need to update the defaults here if they change). If the defaults really do need to be set in order for it to work, I suggest doing this:
- Change the type to `attrsOf (either str (either int bool))`, this makes merging work as one would expect. When generating the result, make sure ints and bools get translated correctly (maybe the toINI generator does that already though).
- Set the defaults by doing `services.rss2email.config = mapAttrs (n: mkDefault) { use-8bit = false; ... };` in the `config` section of this module. This will make it such that all defaults aren't lost if a single gets changed. This also allows the user to see the value of the defaults by looking at the value of this option.

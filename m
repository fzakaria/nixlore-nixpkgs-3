From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: init at 20170209.17b641d
Date: Thu, 16 Feb 2017 12:43:13 +0000
Message-ID: <22777.rc101509330@nixpkgs.nixlore.dev>
In-Reply-To: <22777.patch.29842bcf96b5@nixpkgs.nixlore.dev>
References: <22777@nixpkgs.nixlore.dev> <22777.patch.29842bcf96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22777#discussion_r101509330
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase-gui/default.nix b/pkgs/tools/security/keybase-gui/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      if [ "\$NIX_SKIP_KEYBASE_CHECKS" = "1" ]; then
> +        return
> +      fi
> +      echo "Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check." >&2
> +      exit 1
> +    }
> +
> +    if [ ! -S "\$XDG_RUNTIME_DIR/keybase/keybased.sock" ]; then

Maybe a nitpick: If `$NIX_SKIP_KEYBASE_CHECKS` is set, I don't think these tests should be run at all.

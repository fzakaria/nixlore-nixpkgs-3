From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Fri, 31 Jul 2020 08:39:53 +0000
Message-ID: <88110.rc463481780@nixpkgs.nixlore.dev>
In-Reply-To: <88110.rc463209543@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.rc463209543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r463481780
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,44 +55,102 @@ let
> [...]
> +      # --cmd is needed even if we disable this ${prog} provider or not
> +      [ "--add-flags"
> +        # This shell argument needs to be treated as 1 when calling makeWrapper
> +        # that's why we use concatStringsSep
> +        (lib.concatStringsSep " " [
> +          "--cmd"
> +          # Technically this escaping is for nvim
> +          (lib.escapeShellArg (if withProg then

Thanks again for doing this. I took the liberty just to use this exactly but I changed the indentations a bit with my style.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: install completions
Date: Wed, 06 Feb 2019 12:23:59 +0000
Message-ID: <55282.rc254249756@nixpkgs.nixlore.dev>
In-Reply-To: <55282.rc254215730@nixpkgs.nixlore.dev>
References: <55282@nixpkgs.nixlore.dev> <55282.rc254215730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55282#discussion_r254249756
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -45,6 +45,11 @@ buildPythonApplication rec {
>      cp -r linux-package/{bin,share,lib} $out
>      wrapProgram "$out/bin/kitty" --prefix PATH : "$out/bin:${stdenv.lib.makeBinPath [ imagemagick xsel ]}"
>      runHook postInstall
> +
> +    mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    "$out/bin/kitty" + complete setup fish > "$out/share/fish/vendor_completions.d/kitty.fish"
> +    "$out/bin/kitty" + complete setup bash > "$out/share/bash-completion/completions/kitty.bash"
> +    "$out/bin/kitty" + complete setup zsh > "$out/share/zsh/site-functions/_kitty"

yeah let's drop that for now. If somebody needs ZSH completions, it's still possible to source them in `programs.zsh.shellInit`.

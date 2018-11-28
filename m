From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: install completions
Date: Wed, 28 Nov 2018 21:52:56 +0000
Message-ID: <51083.rc237275879@nixpkgs.nixlore.dev>
In-Reply-To: <51083.patch.e8b06fbada99@nixpkgs.nixlore.dev>
References: <51083@nixpkgs.nixlore.dev> <51083.patch.e8b06fbada99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51083#discussion_r237275879
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubetail/default.nix b/pkgs/applications/networking/cluster/kubetail/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      install -Dm755 kubetail $out/bin/kubetail
> +
> +    install -Dm755 completion/kubetail.bash "$out/share/bash-completion/completions/kubetail"
> +
> +    install -Dt "$out/share/fish/vendor_completions.d/" -m755 completion/kubetail.fish
> +
> +    install -Dm755 completion/kubetail.zsh "$out/share/zsh/site-functions/_kubetail"

@yurrriq the install commands are not consistent and make things confusing, can you swap the input/output in the second command? Otherwise LGTM.

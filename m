From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 24 Apr 2017 13:58:58 +0000
Message-ID: <24314.rc112952593@nixpkgs.nixlore.dev>
In-Reply-To: <24314.patch.52d8f1bc1c9f@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev> <24314.patch.52d8f1bc1c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#discussion_r112952593
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -71,19 +70,21 @@ stdenv.mkDerivation rec {
> [...]
> -    EOF
> +#    tee -a $out/share/fish/config.fish << EOF
> +#    # make fish pick up completions from nix profile
> +#    if status --is-interactive
> +#      set -l profiles (echo \$NIX_PROFILES | ${coreutils}/bin/tr ' ' '\n')[-1..1]
> +#      set fish_complete_path \$profiles"/share/fish/vendor_completions.d" \$fish_complete_path
> +#    end
> +#    EOF

Please remove this if it is not needed anymore.

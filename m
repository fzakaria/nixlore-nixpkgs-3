From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spaceship-prompt: init at 3.7.1
Date: Sun, 11 Nov 2018 02:49:55 +0000
Message-ID: <50177.rc232472896@nixpkgs.nixlore.dev>
In-Reply-To: <50177.rc232472867@nixpkgs.nixlore.dev>
References: <50177@nixpkgs.nixlore.dev> <50177.rc232472867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50177#discussion_r232472896
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/spaceship-prompt/default.nix b/pkgs/shells/zsh/spaceship-prompt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -D -m644 spaceship.zsh "$out/lib/spaceship-prompt/spaceship.zsh"
> +    install -d "$out/share/zsh/themes/"
> +    ln -s "$out/lib/spaceship-prompt/spaceship.zsh" "$out/share/zsh/themes/spaceship.zsh-theme"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Zsh prompt for Astronauts";
> +    homepage = https://github.com/halfo/lambda-mod-zsh-theme/;

Oh good point, I didn't notice that. @nyanloutre Would you mind submitting another PR to fix this?

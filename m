From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-better-npm-completion: init at 2017-07-02
Date: Wed, 04 Mar 2020 07:59:06 +0000
Message-ID: <66428.rc387499426@nixpkgs.nixlore.dev>
In-Reply-To: <66428.patch.92cf96cb6aa5@nixpkgs.nixlore.dev>
References: <66428@nixpkgs.nixlore.dev> <66428.patch.92cf96cb6aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66428#discussion_r387499426
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-better-npm-completion/default.nix b/pkgs/shells/zsh/zsh-better-npm-completion/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    install -D -m 0444 zsh-better-npm-completion.plugin.zsh \
> +      $out/share/zsh/plugins/zsh-better-npm-completion/zsh-better-npm-completion.plugin.zsh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Better completion for npm";
> +    homepage = https://github.com/lukechilds/zsh-better-npm-completion;

```suggestion
    homepage = "https://github.com/lukechilds/zsh-better-npm-completion";
```

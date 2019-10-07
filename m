From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Mon, 07 Oct 2019 19:07:22 +0000
Message-ID: <67670.rc332187444@nixpkgs.nixlore.dev>
In-Reply-To: <67670.rc329301786@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.rc329301786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r332187444
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postInstall = ''
> +    install -d $out/share
> +    cp -r $NIX_BUILD_TOP/go/src/${goPackagePath}/misc/* $out/share
> +    cp -r $out/share/zsh/completions $out/share/zsh/site-functions
> +  '';
> +
> +  meta = {
> +    description = "A CLI to provide enhanced history for your shell";

@worldofpeace yes indeed, the author is quite engaged in the ZSH ecosystem, any other shell support is mostly community driven contributions here and there, hence I'm uncomfortable suggesting using it in fish or similar shell atm.

From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Sat, 28 Sep 2019 10:28:29 +0000
Message-ID: <67670.rc329305697@nixpkgs.nixlore.dev>
In-Reply-To: <67670.rc329301786@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.rc329301786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r329305697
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

It may work with other, but afaik zsh is the only one that is actively supported.
There is an outstanding issue for fish, for example, that prevents it from functioning properly (https://github.com/b4b4r07/history/pull/3).
As I can only attest to the zsh integration, I am not comfortable suggesting it for anything else.

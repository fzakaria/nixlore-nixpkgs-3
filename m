From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Sat, 28 Sep 2019 10:49:18 +0000
Message-ID: <67670.rc329306169@nixpkgs.nixlore.dev>
In-Reply-To: <67670.rc329301445@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.rc329301445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r329306169
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "12dc380zfg3b9k7rcsyzi9dxqh28c4957b3fsx1nxvqvdm3ralm2";
> +  };
> +
> +  goDeps = ./deps.nix;
> +  goPackagePath = "github.com/b4b4r07/history";
> +
> +  postInstall = ''
> +    install -d $out/share

The package installs additional shell integration code that you load via your `zshrc` file, eg.: https://github.com/kampka/nix-packages/blob/master/modules/programs/zsh-history/default.nix#L33

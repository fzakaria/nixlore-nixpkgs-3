From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Thu, 09 Jan 2020 17:11:25 +0000
Message-ID: <73764.rc364860315@nixpkgs.nixlore.dev>
In-Reply-To: <73764.rc364532064@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.rc364532064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r364860315
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplugin/default.nix b/pkgs/shells/zsh/zplugin/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -m0755 git-process-output.zsh "$outdir"
> +
> +    # Zplugin autocompletion
> +    installShellCompletion --zsh _zplugin
> +
> +    # Zplugin-module files
> +    find zmodules/ -type d -exec install -dm 755 "{}" "$outdir/{}" \;
> +    find zmodules/ -type f -exec install -m 744 "{}" "$outdir/{}" \;

Honestly now that I look it better,it seem it would be better if packaged separately

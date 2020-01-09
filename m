From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Thu, 09 Jan 2020 02:14:26 +0000
Message-ID: <73764.rc364532064@nixpkgs.nixlore.dev>
In-Reply-To: <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r364532064
X-GitHub-Login: jonringer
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

should this preserve the same file structure?
```suggestion
    find zmodules/ -type f -exec install -m 744 "{}" "$outdir/zmodules/{}" \;
```

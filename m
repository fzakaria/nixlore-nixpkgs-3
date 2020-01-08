From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Wed, 08 Jan 2020 03:01:23 +0000
Message-ID: <73764.rc364046479@nixpkgs.nixlore.dev>
In-Reply-To: <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r364046479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplugin/default.nix b/pkgs/shells/zsh/zplugin/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    # Zplugin's source files
> +    install -dm0755 "$outdir"
> +    install -m0644 zplugin{,-side,-install,-autoload}.zsh "$outdir"
> +    install -m0755 git-process-output.zsh "$outdir"
> +
> +    # Zplugin autocompletion
> +    install -dm0755 "$out/share/zsh/site-functions"
> +    install -m0744 _zplugin "$out/share/zsh/site-functions"

can be replaced with 
```suggestion
    installShellCompletion --zsh _zplugin
```

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Mon, 18 Nov 2019 02:33:41 +0000
Message-ID: <65429.rc347182659@nixpkgs.nixlore.dev>
In-Reply-To: <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev> <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#discussion_r347182659
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix b/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cd "../themes"
> +    install -dm0755 "$_themesdir"
> +    install -m0644 -- *.ini "$_themesdir"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Syntax-highlighting for Zshell";
> +    homepage = https://github.com/zdharma/fast-syntax-highlighting ;

```suggestion
    homepage = "https://github.com/zdharma/fast-syntax-highlighting";
```
https://github.com/NixOS/rfcs/pull/45

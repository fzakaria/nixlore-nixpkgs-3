From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gh: init at 0.5.3
Date: Tue, 04 Feb 2020 03:36:32 +0000
Message-ID: <79199.rc374459783@nixpkgs.nixlore.dev>
In-Reply-To: <79199.patch.eb957383b772@nixpkgs.nixlore.dev>
References: <79199@nixpkgs.nixlore.dev> <79199.patch.eb957383b772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79199#discussion_r374459783
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  subPackages = [ "cmd/gh" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    $out/bin/gh completion -s bash > gh.bash
> +    $out/bin/gh completion -s fish > gh.fish
> +    $out/bin/gh completion -s zsh > gh.zsh
> +    installShellCompletion gh.{bash,fish,zsh}

This would be better IMHO:
```bash
for shell in bash fish zsh do;
    $out/bin/gh completion -s $shell > gh.$shell
    installShellCompletion gh.$shell
done
````

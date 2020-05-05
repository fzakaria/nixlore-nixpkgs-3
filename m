From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.powerline: Added fish binding
Date: Tue, 05 May 2020 04:12:13 +0000
Message-ID: <86874.rc419853815@nixpkgs.nixlore.dev>
In-Reply-To: <86874.patch.7208fa18dce7@nixpkgs.nixlore.dev>
References: <86874@nixpkgs.nixlore.dev> <86874.patch.7208fa18dce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86874#discussion_r419853815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>  
>      install -dm755 "$out/share/tmux"
>      install -m644 "powerline/bindings/tmux/powerline.conf" "$out/share/tmux/powerline.conf"
> +    
> +    install -dm755 "$out/share/fish/vendor_functions.d"
> +    install -m644 "powerline/bindings/fish/powerline-setup.fish" "$out/share/fish/vendor_functions.d/powerline-setup.fish"

```suggestion
    installShellCompletion powerline/bindings/fish/powerline-setup.fish
```
... else where
```
nativeBuildInputs = [ installShellFiles ];
```

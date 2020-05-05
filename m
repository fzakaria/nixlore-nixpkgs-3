From: "justin-gerhardt" <justin-gerhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.powerline: Added fish binding
Date: Tue, 05 May 2020 15:12:23 +0000
Message-ID: <86874.rc420187116@nixpkgs.nixlore.dev>
In-Reply-To: <86874.rc419853815@nixpkgs.nixlore.dev>
References: <86874@nixpkgs.nixlore.dev> <86874.rc419853815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86874#discussion_r420187116
X-GitHub-Login: justin-gerhardt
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

I had seen that, however `installShellCompletion` can't be used in this case. The integration has to be installed to vendor_functions.d and not vendor_completions.d, as Powerline provides a function not a completion. I don't see any helper functions for installing functions.

From: "matoruru" <matoruru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim module: init at 0.3.4
Date: Fri, 02 Aug 2019 00:24:03 +0000
Message-ID: <62938.rc309944328@nixpkgs.nixlore.dev>
In-Reply-To: <62938.rc309480179@nixpkgs.nixlore.dev>
References: <62938@nixpkgs.nixlore.dev> <62938.rc309480179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62938#discussion_r309944328
X-GitHub-Login: matoruru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,26 @@
> [...]
> +        using the EDITOR environment variable.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.defaultEditor {
> +    environment.systemPackages = [ pkgs.neovim ];
> +    environment.variables = { EDITOR = mkOverride 900 "nvim"; };

I see. Thank you for this discussion. I also guess this PR is not useful. It is better to go a another way like you said on a another PR.

A better way(for information):


> There's nothing special about the string `nvim` that makes it safe though. What if you created an editor whose binary is called "aaaaaaaaaaaaaaaaaa"?
> 
> With an option like `programs.defaultEditor = pkgs.neovim`, you could mark the `neovim` package itself as an editor where the binary is called `nvim`, like
> 
> ```nix
> stdenv.mkDerivation {
>   name = "neovim";
>   # ...
>   passthru = {
>     hasEditor = "nvim";
>   };
> }
> ```
> 
> Then the module can do an assertion that the options value has the `hasEditor` attribute, and set the `EDITOR` variable to its value, like this:
> 
> ```nix
> {
>   assertions = [{
>     assertion = programs.defaultEditor ? hasEditor;
>     message = "The package defined in programs.defaultEditor is not an editor";
>   }];
>   
>   environment.systemPackages = [ programs.defaultEditor ];
>   environment.EDITOR = programs.defaultEditor.hasEditor;
> 
> }
> ```
> 
> That would then
> 
> * Be safe, as you can't assign packages that aren't editors
> * Be safe, because it would be obvious that you can't assign different values to a single option
> * Not clutter the module and option listing with a new option for every editor

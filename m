From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sun, 24 Feb 2019 14:48:01 +0000
Message-ID: <56250.rc259624192@nixpkgs.nixlore.dev>
In-Reply-To: <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r259624192
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -147,6 +147,15 @@ self: super: {
>     '';
>    });
>  
> +  deoplete-tabnine = super.deoplete-tabnine.overrideAttrs(old: {
> +    buildInputs = [ curl ];

For cross compilation correctness sake, this should be `nativeBuildInputs = [ curl ]`, because `curl` is only used during the build of the package. `buildInputs` is for things that will end up being used by the architecture running the package.

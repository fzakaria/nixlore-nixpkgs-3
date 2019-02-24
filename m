From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sun, 24 Feb 2019 15:26:36 +0000
Message-ID: <56250.rc259625812@nixpkgs.nixlore.dev>
In-Reply-To: <56250.rc259624192@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.rc259624192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r259625812
X-GitHub-Login: softinio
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

@Infinisil Thanks for the tip, didn't know about `nativeBuildInputs`. Just pushed the change.

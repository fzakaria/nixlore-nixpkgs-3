From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Tue, 15 Dec 2026 16:40:17 +0000
Message-ID: <600468.rc4933058312@nixpkgs.nixlore.dev>
In-Reply-To: <600468.rc4878460015@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.rc4878460015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4933058312
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215164017.rAAUmONNbTj0nucCoXB-DFsau-cKDOgMMhE45z_sNU0@z>

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3351,6 +3351,15 @@ assertNoAdditions {
>      dependencies = [ self.nvim-dap ];
>    };
>  
> +  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {
> +    buildPhase = ''
> +      runHook preBuild
> +      mkdir -p parser
> +      $CC -shared -fPIC -O2 -I src src/parser.c -o parser/dap_repl.so

I see only two solutions to this:

1. Drop the plugin. There is no sense in adding something that is broken. And it is unmaintained, which is what we try to avoid having in nixpkgs
2. Patch the plugin, if you really need it

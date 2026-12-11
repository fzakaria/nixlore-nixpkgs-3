From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Fri, 11 Dec 2026 10:00:33 +0000
Message-ID: <600468.rc4886113006@nixpkgs.nixlore.dev>
In-Reply-To: <600468.rc4878460015@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.rc4878460015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4886113006
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211100033.1ubkmru-u4e7B15DpxPnblwiXzcHMd0oQbIjrEBdPqU@z>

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

> In that case would changing the nvim-treesitter dependency to nvim-treesitter-legacy fix this?

I thought we removed it half a year ago... Nothing should depend on it, I will open a PR soon

Oh, you are right, sorry. It supports the main branch, but it is broken. It calls `require("nvim-treesitter.config").get_installed("parsers")`, which only returns parsers installed by `nvim-treesitter`, and not custom parsers.

- https://github.com/LiadOz/nvim-dap-repl-highlights/blob/f31deba47fe3ee6ff8d2f13d9dbd06b2d1ae06b5/lua/nvim-dap-repl-highlights/utils.lua#L11
- https://github.com/nvim-treesitter/nvim-treesitter/blob/a7250f678e38943f12cd72c6d962ad564626c0aa/lua/nvim-treesitter/config.lua#L52
- https://github.com/nvim-treesitter/nvim-treesitter/blob/a7250f678e38943f12cd72c6d962ad564626c0aa/lua/nvim-treesitter/config.lua#L30

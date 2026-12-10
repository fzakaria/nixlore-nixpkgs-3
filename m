From: "lucasbclarke" <lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 20:45:03 +0000
Message-ID: <600468.rc4878958366@nixpkgs.nixlore.dev>
In-Reply-To: <600468.rc4878460015@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev> <600468.rc4878460015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468#discussion_r4878958366
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210204503.XmBjJfsWu8q1c68H0le3fYpTmnzY2lf_WxDDnDcK0cU@z>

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

In that case would changing the nvim-treesitter dependency to nvim-treesitter-legacy fix this?

I also found the following in lua/nvim-dap-repl-highlights/init.lua, which seems to discern between either the new or the old version of nvim-treesitter, if that is relevant.

``` lua
  -- Try to call the function that only exists in nvim-treesitter's master branch
  local ok, parser_config = pcall(ts_parsers.get_parser_configs)
  if ok then
    parser_config[M.PARSER_NAME] = {
      install_info = {
        url = parser_path,
        files = { "src/parser.c" },
      },
    }
  else
    -- `main` branch
    vim.api.nvim_create_autocmd("User", {
      group = vim.api.nvim_create_augroup("nvim_dap_repl_highlights", {}),
      pattern = "TSUpdate",
      callback = function()
        -- This `require` statement must be inlined. Otherwise, the `parsers` table will be reset.
        require("nvim-treesitter.parsers")[M.PARSER_NAME] = {
          install_info = {
            path = parser_path,
          },
        }
      end,
    })
  end
```

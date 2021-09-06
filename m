From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.coc-nvim: 0.0.72 -> 0.0.73 (and change override)
Date: Mon, 06 Sep 2021 15:20:55 +0000
Message-ID: <64749.c913724665@nixpkgs.nixlore.dev>
In-Reply-To: <64749@nixpkgs.nixlore.dev>
References: <64749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64749#issuecomment-913724665
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @malob @teto, sorry for the desperate call in this PR but this is all I found on my current (related) issue and I was wondering if you could point me in the right direction? I don't understand all the NodeJS stuff and have always struggled understanding how `coc.nvim` is packaged in `nixpkgs`, does not seem easy to override.

I upgraded to the latest NixOS unstable and I am now getting this error:
```
UnhandledRejection: request error nvim_call_function - Vim:E117: Unknown function: coc#util#has_preview
```
This happens when I use `coc-metals`, an LSP client for Scala.

  Click here to see the full logs```
  ## versions

  vim version: NVIM v0.5.0
  node version: v12.20.1
  coc.nvim version: 0.0.80-3086844413
  coc.nvim directory: /nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim
  term: alacritty 
  platform: linux

  ## Log of coc.nvim

2021-09-06T17:16:17.891 WARN (pid:164446) [attach] - Plugin not ready when received "highlight" []
2021-09-06T17:16:18.353 INFO (pid:164446) [services] - registered service "languageserver.dhall"
2021-09-06T17:16:18.354 INFO (pid:164446) [services] - registered service "languageserver.haskell"
2021-09-06T17:16:18.356 INFO (pid:164446) [services] - registered service "languageserver.nix"
2021-09-06T17:16:18.408 INFO (pid:164446) [plugin] - coc.nvim 0.0.80-3086844413 initialized with node: v12.20.1 after 455ms
2021-09-06T17:16:19.159 INFO (pid:164446) [attach] - receive notification: highlight []
2021-09-06T17:16:22.801 INFO (pid:164446) [language-client-index] - Language server "metals" started with 165108
2021-09-06T17:16:31.576 ERROR (pid:164446) [node-client] - request error on "nvim_call_function" [ 'coc#util#has_preview', [] ] Vim:E117: Unknown function: coc#util#has_preview Error
    at ON.request (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:30:34613)
    at ON.call (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:33:3671)
    at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:8185
    at Generator.next (native)
    at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:856
    at new Promise (native)
    at r (/nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:604)
    at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:7801
    at Oe (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:37:1456)
    at tm (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:36:11231)
2021-09-06T17:16:31.583 ERROR (pid:164446) [server] - unhandledRejection  Promise {
  <rejected> Error
      at ON.request (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:30:34613)
      at ON.call (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:33:3671)
      at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:8185
      at Generator.next (native)
      at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:856
      at new Promise (native)
      at r (/nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:604)
      at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:7801
      at Oe (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:37:1456)
      at tm (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:36:11231)
} Error
    at ON.request (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:30:34613)
    at ON.call (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:33:3671)
    at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:8185
    at Generator.next (native)
    at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:856
    at new Promise (native)
    at r (/nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:604)
    at /nix/store/zcbcx718l1dy09rz8lrvqd1cs1y64smn-vimplugin-coc-metals-1.0.7/share/vim-plugins/coc-metals/lib/index.js:28:7801
    at Oe (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:37:1456)
    at tm (/nix/store/xpkfvzymnhcra7w1zyg62mrllbkpz5qk-vimplugin-coc.nvim-2021-08-23/share/vim-plugins/coc.nvim/build/index.js:36:11231)
2021-09-06T17:17:40.875 INFO (pid:164446) [attach] - receive notification: doAutocmd [
  1,
  {
    regcontents: [ '' ],
    visual: false,
    inclusive: true,
    regname: '',
    operator: 'c',
    regtype: 'v'
  },
  3,
  1003
]
2021-09-06T17:17:41.383 INFO (pid:164446) [completion-complete] - Results from: buffer
2021-09-06T17:17:41.590 INFO (pid:164446) [completion-complete] - Results from: around,buffer
2021-09-06T17:17:42.585 INFO (pid:164446) [attach] - receive notification: highlight []
2021-09-06T17:17:46.093 INFO (pid:164446) [attach] - receive notification: showInfo []
```
Maintainers have suggested upgrading to the latest `coc.nvim` where this is allegedly fixed, but I don't know how to.

Appreciate any hints, thanks! 🙏🏽

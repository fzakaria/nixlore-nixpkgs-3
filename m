From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Thu, 30 Jul 2020 02:33:33 +0000
Message-ID: <88110.rc462698551@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r462698551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,46 +55,95 @@ let
> [...]
> -        makeWrapper "$(readlink -v --canonicalize-existing "${bin}")" \
> -          "$out/bin/nvim" --add-flags " \
> -        --cmd \"${if withNodeJs then "let g:node_host_prog='${nodePackages.neovim}/bin/neovim-node-host'" else "let g:loaded_node_provider=1"}\" \
> -        --cmd \"${if withPython then "let g:python_host_prog='$out/bin/nvim-python'" else "let g:loaded_python_provider = 1"}\" \
> -        --cmd \"${if withPython3 then "let g:python3_host_prog='$out/bin/nvim-python3'" else "let g:loaded_python3_provider = 1"}\" \
> -        --cmd \"${if withRuby then "let g:ruby_host_prog='$out/bin/nvim-ruby'" else "let g:loaded_ruby_provider=1"}\" " \
> -        --suffix PATH : ${binPath} \
> -        ${optionalString withRuby '' --set GEM_HOME ${rubyEnv}/${rubyEnv.ruby.gemPath}'' }

Hm it's closer to the original now, but there's still some differences. For one, `GEM_HOME` isn't set anymore when generating the `rplugin.vim`, same for `PATH`. The current code can really only deal with command line arguments though.

What could be done instead is to compute a shared set of `makeWrapper` args as here first (which will not include the `rplugin.vim` ones), wrap the binary with those, call it for determining `rplugin.vim`, then call `makeWrapper` on the original unwrapped binary once again, but this time including the `rplugin.vim` options

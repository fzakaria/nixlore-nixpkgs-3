From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Thu, 30 Jul 2020 08:50:21 +0000
Message-ID: <88110.rc462848343@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r462848343
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -100,6 +143,8 @@ let
>        + optionalString (configure != {}) ''
>          echo "Generating remote plugin manifest"
>          export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
> +        ${optionalString withRuby "export GEM_HOME=${rubyEnv}/${rubyEnv.ruby.gemPath}"}
> +        ${optionalString (binPath != "") "export PATH=$PATH:${binPath}"}

@Infinisil I did set GEM_HOME here, I forgot `PATH` but I added it here now in https://github.com/NixOS/nixpkgs/pull/88110/commits/159895f6793c315656a78b523ecdeb4f52de3c00 (not the commit you last reviewed).

The next commit -  https://github.com/NixOS/nixpkgs/pull/88110/commits/845a1371a0bc6abfcbf1c43c01d2f37bd0050c54, implements what you described:

> wrap the binary with those, call it for determining rplugin.vim, then call makeWrapper on the original unwrapped binary once again ...

And I'm not sure which is better. The nix variable's names are longer :hear_no_evil: and IMO it's a maybe a tiny bit harder to understand what's going on when there's two `makeWrapper` calls? I added comments which thoroughly explain how everything works.

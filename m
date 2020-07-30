From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Thu, 30 Jul 2020 19:04:39 +0000
Message-ID: <88110.rc463209543@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r463209543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,44 +55,102 @@ let
> [...]
> +      # --cmd is needed even if we disable this ${prog} provider or not
> +      [ "--add-flags"
> +        # This shell argument needs to be treated as 1 when calling makeWrapper
> +        # that's why we use concatStringsSep
> +        (lib.concatStringsSep " " [
> +          "--cmd"
> +          # Technically this escaping is for nvim
> +          (lib.escapeShellArg (if withProg then

This section can be simplified by only using a single `--add-flags` argument (uncommented):
```nix
{
  initialMakeWrapperArgs =
    let
      flags = lib.concatLists (lib.mapAttrsToList (prog: withProg: [
        "--cmd"
        (if withProg
        then "let g:${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
        else "let g:loaded_${prog}_provider=1")
      ]) hostprog_check_table);
    in [
      "${neovim}/bin/nvim" "${placeholder "out"}/bin/nvim"
      "--argv0" "$0"
      "--add-flags" (lib.escapeShellArgs flags)
    ] ++ lib.optionals withRuby [
      "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
    ] ++ lib.optionals (binPath != "") [
      "--suffix" "PATH" ":" binPath
    ];
}
```

Also note that generally there should never be a need to call `concatStringsSep " "` when you properly use `escapeShellArgs`, so I refactored it for that here.

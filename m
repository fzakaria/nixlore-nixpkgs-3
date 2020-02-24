From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Mon, 24 Feb 2020 00:30:55 +0000
Message-ID: <80657.rc383055402@nixpkgs.nixlore.dev>
In-Reply-To: <80657.patch.976aa974354a@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev> <80657.patch.976aa974354a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#discussion_r383055402
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -249,6 +252,18 @@ self: super: {
> [...]
> +    patchPhase = ''
> +      substituteInPlace plugin/notational_fzf.vim \
> +        --replace "'rg'" "'${ripgrep}/bin/rg'" \
> +        --replace \
> +        "let s:python_executable = executable('pypy3') ? 'pypy3' : 'python3'" \
> +        "let s:python_executable = '${python3}/bin/python3'"
> +    '';
> +    buildInputs = [ ripgrep python3 ];

if these are being patched in, I don't you need them to be in buildInputs. Due to contextual strings, the related packages will be added to the derivation/runtime closure.
```suggestion
```

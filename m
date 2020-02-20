From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.vimrcFile: fixes packpath order
Date: Thu, 20 Feb 2020 19:48:45 +0000
Message-ID: <78385.c589275434@nixpkgs.nixlore.dev>
In-Reply-To: <78385@nixpkgs.nixlore.dev>
References: <78385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78385#issuecomment-589275434
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@megheaiulian I can reproduce the issue with such minimal `shell.nix`:
```nix
with import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/5d2ea07f02ba60aa7af2388381f14dd62a0978dc.tar.gz) {};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    (neovim.override {
      configure = {
        customRC = ''
          set shiftwidth=2
          set softtabstop=2
          set expandtab

          call coc#config('coc', {
          \ 'preferences': {
          \   'codeLens.enable': "true",
          \   'colorSupport': "true",
          \   'extensionUpdateCheck': "never",
          \   'formatOnSaveFiletypes': [ "go" ],
          \ },
          \ 'suggest': {
          \   'acceptSuggestionOnCommitCharacter': "true",
          \   'enablePreview': "true",
          \   'timeout': 2000,
          \   'triggerAfterInsertEnter': "true",
          \ },
          \})
        '';
        packages.myVimPackage = with vimPlugins; {
          start = [
            coc-nvim
          ];
          opt = [ ];
        };
        # Works fine with:
        #plug.plugins = with vimPlugins; [
        #  coc-nvim
        #];
      };
    })
  ];
}
```
I'm getting this error with package system:
```
Error detected while processing /nix/store/0jgkc9zhi5h40xqkkd27wa343mshzx3l-vimrc:
line   30:
E117: Unknown function: coc#config
```
While with `plug` implementation it just works.

EDIT: Replaced `<nixpkgs>` by link to https://github.com/NixOS/nixpkgs/pull/78385/commits/5d2ea07f02ba60aa7af2388381f14dd62a0978dc tarball

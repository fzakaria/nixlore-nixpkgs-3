From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Sat, 10 Mar 2018 21:04:36 +0000
Message-ID: <33391.c372066712@nixpkgs.nixlore.dev>
In-Reply-To: <33391@nixpkgs.nixlore.dev>
References: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-372066712
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had a try at getting this to work
```nix
{
  LanguageClient-neovim =
    let
      LanguageClient-neovim-src = fetchgit {
        url = "https://github.com/autozimu/LanguageClient-neovim";
        rev = "fbc46862af7fa254f74f1108149fd0669c46f1ad";
        sha256 = "1wrrmikriyw8an8hn7240igcaca9a0ykh1j0dfy45kslxkmqkk3r";
      };
      LanguageClient-neovim-bin = rustPlatform.buildRustPackage {
        name = "LanguageClient-neovim-bin";
        src = LanguageClient-neovim-src;

        cargoSha256 = "0c2sklpvab63a1f1mhcq9abq5m2srkj52ypq7dq44g8ngn2a05ka";
      };
    in buildVimPluginFrom2Nix { # created by nix#NixDerivation
      name = "LanguageClient-neovim-2018-03-06";
      src = LanguageClient-neovim-src;
     
      dependencies = [];
      propogatedBuildInputs = [ LanguageClient-neovim-bin ];

      preFixup = ''
        substituteInPlace "$out"/share/vim-plugins/LanguageClient-neovim/plugin/LanguageClient.vim \
          --replace "let l:command = [s:root . '/bin/languageclient']" "let l:command = ['${LanguageClient-neovim-bin}/bin/languageclient']"
      '';
    };
}
```

I couldn't see a way to make it look reasonable as a patch for `vim2nix` though without at least 2 derivations (either in a let binding or a recursive set).

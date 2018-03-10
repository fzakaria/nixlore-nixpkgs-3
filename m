From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Sat, 10 Mar 2018 15:38:32 +0000
Message-ID: <33391.c372038958@nixpkgs.nixlore.dev>
In-Reply-To: <33391@nixpkgs.nixlore.dev>
References: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-372038958
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a working expression:
```
  LanguageClient-neovim = let x = rustPlatform.buildRustPackage {
    name = "vimplugin-LanguageClient-neovim-2018-03-10";
    src = fetchgit {
      url = "https://github.com/autozimu/LanguageClient-neovim";
      rev = "afd61dabf0989d081f0d2654d0e3888103faef75";
      sha256 = "1hcx48y52k4flz0lw95pvdcwkn9h969fz6mq9ixxmvvbzzcb34gl";
    };

    cargoSha256 = "0c2sklpvab63a1f1mhcq9abq5m2srkj52ypq7dq44g8ngn2a05ka";

    installPhase = ''
      cp target/release/languageclient bin/
      target=$out/${rtpPath}/LanguageClient-neovim
      mkdir -p $out/${rtpPath}
      cp -r . $target
      ${vimHelpTags}
      vimHelpTags $target
      if [ -n "$addonInfo" ]; then
        echo "$addonInfo" > $target/addon-info.json
      fi
    '';

  }; in x // {rtp = "${x}/${rtpPath}/LanguageClient-neovim";};
```

I think probably buildVimPlugin and/or buildRustPackage should be refactored so they can be combined more easily.

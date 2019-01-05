From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-qt: wrap in separate derivation
Date: Sat, 05 Jan 2019 13:06:32 +0000
Message-ID: <53447.c451653920@nixpkgs.nixlore.dev>
In-Reply-To: <53447@nixpkgs.nixlore.dev>
References: <53447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53447#issuecomment-451653920
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone should make sure I didn't mess up the darwin wrapper @NixOS/darwin-maintainers. You can test ist by building and executing

```nix
neovim-qt.override {
  neovim = neovim.override {
    configure = {
      customRC = ''
        normal iIt worked!
      '';
    };
  };
}
```

Which should then start neovim-qt and show the text "It worked!".

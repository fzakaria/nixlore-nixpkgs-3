From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Mon, 08 Apr 2019 00:58:41 +0000
Message-ID: <59091.c480649654@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480649654
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated nixpkgs to latest, re-ran `-iA nixpkgs.myderivation`, and deleted `~/.texlive2018`. Now dvipng works! But Anki still doesn't. Is there a way I could force Anki to be reinstalled completely fresh? I tried removing it from my derivation and running `nix-collect-garbage`, then re-running `-iA nixpkgs.myderivation`.

To clarify, `nixpkgs.myderivation` is `.config/nixpkgs/config.nix` whose contents is `packageOverrides = with pkgs; buildEnv { name = "myderivation"; paths = [ texlive.combined.scheme-full anki ]; }; ...`

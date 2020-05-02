From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 08:02:18 +0000
Message-ID: <86459.c622834238@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-622834238
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I made one more commit suggestion: add each individual font available as an attribute of `nerdfonts`. So one can install `nerdfonts.agave` or `nerdfonts.source-code-pro` instead of `(nerdfonts.override {fonts=["Agave"];})` and so on. A bit of simplicity. Also, I was hoping that `nix search` would now find these attributes so if one searched  `nix search iosevka`, one would get a result that included `nerdfonts.iosevka`. However, it doesn't seem to work with what I did and I'm not sure how to make that work.. I think it'd be really nice for the user experience. Otherwise, users need to  know that a) nerdfonts is the right package, b) there's `fonts` argument which needs to be (or can be) overridden and c) how is the name of the font written exactly in nerdfonts repository. This doesn't break anything that worked before, because I just used `passthru`.

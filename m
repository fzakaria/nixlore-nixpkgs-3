From: "frigatefreedom" <frigatefreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs "No GSettings schemas" error
Date: Mon, 13 Mar 2017 17:20:32 +0000
Message-ID: <23845.c286178699@nixpkgs.nixlore.dev>
In-Reply-To: <23845@nixpkgs.nixlore.dev>
References: <23845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23845#issuecomment-286178699
X-GitHub-Login: frigatefreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using info from here: https://github.com/NixOS/nixpkgs/issues/23160 
I added in configuration.nix:

`
nixpkgs.config = {
 
    packageOverrides = pkgs: {
        emacs = pkgs.lib.overrideDerivation (pkgs.emacs.override {
            # Use gtk2
            withGTK2 = true;
            withGTK3 = false;
        });
    };
};
`

After building emacs with gtk2 issue was resolved.
Why don't make emacs build with gtk2 by default?

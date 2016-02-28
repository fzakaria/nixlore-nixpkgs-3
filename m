From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Sun, 28 Feb 2016 10:48:17 +0000
Message-ID: <13537.c189838862@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-189838862
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @lethalman. I know too little about gtk\* themes.

##### Icon themes

It depends on the theme. I use the tango theme installed via `nix-env` and it works, because the theme did generate its `icon-theme.cache` when building itself. I'd think we should fix the individual themes to do so. (It means introducing extra build-time-only dependencies, but I personally don't think that's a problem, especially if we allow building the stuff on Hydra.)

There's this problem of not regenerating on installation into an user/system env, but IMO it's better done individually except for themes that are meant to compose (probably just the "hicolor" theme).

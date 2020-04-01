From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Wed, 01 Apr 2020 17:29:01 +0000
Message-ID: <83174.c607386305@nixpkgs.nixlore.dev>
In-Reply-To: <83174@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#issuecomment-607386305
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patching is quite a tedious process, and the resulting fonts are considered to be Nerd Fonts as well.

What makes them "Nerd Fonts"? The patcher you've got there seems to just depend on `fontforge`, i.e. it's not obviously anything to do with Nerd Fonts at all (and you don't even patch the downloaded Nerd Fonts, as far as I can see!).

At the moment this derivation does what it says on the tin: it packages the Nerd Fonts. If we want to also patch some other fonts and bundle up some fonts together, we can do that in a separate derivation and compose them together - that's nice with Nix and more discoverable to boot.

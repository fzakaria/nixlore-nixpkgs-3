From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Wed, 01 Apr 2020 14:35:21 +0000
Message-ID: <83174.c607286865@nixpkgs.nixlore.dev>
In-Reply-To: <83174@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#issuecomment-607286865
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patching is quite a tedious process, and the resulting fonts are considered to be Nerd Fonts as well. So if were to create a Nerd variant of a certain font, it would take a while to patch all the fonts. 

The nerdfonts derivation is just a clustering of Nerd fonts, so I just added it into it. I needed it to patch a font to use while ricing, but the patcher is pretty bad still (tried on Comfortaa) and it wasn't ideal.

I guess there isn't a reason why this derivation should be responsible for patching other fonts. It could be a hook, but we don't have derivations of all the individual nerdfonts in nixpkgs yet, so I don't see the reason for just leaving a hook hanging around.

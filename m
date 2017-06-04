From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36.pkgs.simplejson build fails on macOS
Date: Sun, 04 Jun 2017 15:55:35 +0000
Message-ID: <26171.c306048683@nixpkgs.nixlore.dev>
In-Reply-To: <26171@nixpkgs.nixlore.dev>
References: <26171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26171#issuecomment-306048683
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I've been looking into this more now. The source downloaded and installed manually sans-Nix  perfectly fine. It also builds fine. Something about the nix build step is causing a tiny floating point error which is throwing off the test. 

Is there a hook to selectively disable the tests for just this module? Disabling all tests on Darwin I feel is far too hamfisted.

I re-built it in an isolated as possible system and no change unfortunately. I am not sure if its a problem with my specific nix install but I doubt it. I'd be interested to hear if anyone has had this problem, because this breaks a load of pretty popular packages on Darwin.

But if its built outside of nix, then there is seemingly no problem. Which is weird.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Tue, 24 Dec 2019 22:42:50 +0000
Message-ID: <57477.c568808290@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-568808290
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst `--fast` seems to only turn off building Nix before the actual system build, which `nix-instantiate` doesn't do already anyways. In this issue I'm also mainly focusing on evaluation time, since build time varies depending on what you already have built, whereas evaluation time is constant, even for no changes at all.

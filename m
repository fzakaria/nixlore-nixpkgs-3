From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add defaults option
Date: Wed, 15 May 2019 21:04:56 +0000
Message-ID: <49506.c492823372@nixpkgs.nixlore.dev>
In-Reply-To: <49506@nixpkgs.nixlore.dev>
References: <49506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49506#issuecomment-492823372
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man, this PAM config sure is a mess..

I'm pretty sure this option here isn't strictly needed actually, the module system itself should allow you to set `text = mkDefault "some extra text"` which should concatenate with the default specified there. It would probably even make more sense to change the PAM module to not use `mkDefault` there such that you don't need a `mkDefault` to add to it, oh well. Note that you might need `mkAfter` to control the ordering of it, so `text = mkDefault (mkAfter "some extra text after the default definition")` should work.

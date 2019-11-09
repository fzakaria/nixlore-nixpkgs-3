From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Sat, 09 Nov 2019 09:35:20 +0000
Message-ID: <27604.c552082949@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552082949
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau that's just a tooling problem. We have to teach our tools to do this. Hydra, r-ryantm, ofBorg and maybe `nix build --with-tests`.

I think it would even be useful to extract the checkPhase to its own derivation, so that changing the test doesn't cause a rebuild for the program's derivation.

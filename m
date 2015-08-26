From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Wed, 26 Aug 2015 23:13:37 +0000
Message-ID: <4855.c135202499@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135202499
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how this could be solved via `nix-support/*` files; it definitely needs to be done on the nix expression level. Consider that when cross compiling, `nativeBuildInputs = [foo]` and `buildInputs = [foo]` cause entirely different `foo` derivations to be added as dependencies.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freeplane: init at 1.6.13
Date: Sat, 17 Feb 2018 09:15:50 +0000
Message-ID: <34752.c366428443@nixpkgs.nixlore.dev>
In-Reply-To: <34752@nixpkgs.nixlore.dev>
References: <34752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34752#issuecomment-366428443
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@razvan-panda I expect `gradle dist` still requires network access during the build? If so, you must find a way to make the dependencies `dist` acquires explicit. Usually there's some form of tooling that parses dependency information and dumps corresponding Nix expressions; per @Mic92's comment I suppose you'll need to do this by hand somehow.

I seem to recall that @NeQuissimus has done some work with gradle in the past, they might know more.

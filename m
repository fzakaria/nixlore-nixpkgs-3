From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Thu, 21 Dec 2017 05:24:33 +0000
Message-ID: <32866.c353261220@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-353261220
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, you need to change the speech synthesiser. `generic` (default?) and `cicero` do not work, `dummy` is pretty useless. Pico is the only one that should work, since `env $(nix-build -A speechd)/bin/spd-say "Hello word!" -o pico` does speak, but Orca does not seem to like this one either. If you build `speechd` with `espeak` or `flite`, that finally works.

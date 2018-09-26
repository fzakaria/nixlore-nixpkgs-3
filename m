From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark is broken on 18.03
Date: Wed, 26 Sep 2018 19:56:39 +0000
Message-ID: <47404.c424848828@nixpkgs.nixlore.dev>
In-Reply-To: <47404@nixpkgs.nixlore.dev>
References: <47404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47404#issuecomment-424848828
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when installed via `nix-env` or in the system-wide `configuration.nix` ? 

It's a well known limitation of Qt applications in NixOS that they often don't work in nix-shell or  nix run, because Qt apps load plugins and search the environment at runtime. It's a bit contrary to nix philosophy but at the moment there doesn't seem to be a better solution.

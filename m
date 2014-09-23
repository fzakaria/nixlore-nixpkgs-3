From: "thespacepanda" <thespacepanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using zsh as your default shell makes nix-shell have a strange prompt
Date: Tue, 23 Sep 2014 03:43:05 +0000
Message-ID: <4178.c56473367@nixpkgs.nixlore.dev>
In-Reply-To: <4178@nixpkgs.nixlore.dev>
References: <4178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4178#issuecomment-56473367
X-GitHub-Login: thespacepanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have isolated and solved the issue. It seems I had pkgs.bash installed instead of pkgs.bashInteractive. Installing bashInteractive fixed the readline problem as well as the strange prompt. Maybe bashInteractive should be installed by default (it may be and I just removed it by switching to zsh and explicitly listing pkgs.bash in system wide packages, followed by a garbage collect).

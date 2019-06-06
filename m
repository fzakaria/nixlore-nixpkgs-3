From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Thu, 06 Jun 2019 20:00:03 +0000
Message-ID: <62153.c499644864@nixpkgs.nixlore.dev>
In-Reply-To: <62153@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#issuecomment-499644864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only comment left that may be blocking is this is a principal of whether to use `systemd.packages` or define everything manually within the module. (raised by @peterhoeg)

I generally tend to prefer if there's a service upstream that we could use, and they're practically identical...
If we were to use it we'd have to establish the alias manually though like network-manager https://github.com/NixOS/nixpkgs/blob/97aba37876c4513102b0acef05f3438c0b896840/pkgs/tools/networking/network-manager/default.nix#L102

No real loss in leaving it as is, no?

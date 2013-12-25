From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Wed, 25 Dec 2013 14:58:50 +0000
Message-ID: <1407.c31200509@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31200509
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about splitting the kippo nixos module and the kippo package? Other nixos modules/services tend to be written that way; add the package to pkgs/<somewhere>/kippo/default.nix and then just add service config in the nixos module. But I guess this depends on whether the path to kippo.cfg can be given at runtime.

Maybe use "${pkgs.iptables}/sbin/iptables" instead of just "iptables" so that the services doesn't depend on iptables being in PATH?

What happens if the firewall isn't enabled? (Use assertion on networking.firewall.enable?)

About whitespace. Use 2 spaces per indent level. 4 spaces in shell code. And please add whitespace consistently around '=' and next to brackets.

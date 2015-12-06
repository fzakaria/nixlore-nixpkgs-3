From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Sun, 06 Dec 2015 19:38:52 +0000
Message-ID: <1248.c162340265@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162340265
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this by adding `networking.extraHosts = "127.0.0.1 crystal"`.

But this should be a trivial fix in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/networking.nix#L136

Replacing `127.0.0.1 localhost` with `127.0.0.1 localhost ${cfg.hostName}` should do the trick.
Adding an equivalent to the IPv6 config would also make sense.

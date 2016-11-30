From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH in /var/lib/cups/cupsd.conf can become outdated
Date: Wed, 30 Nov 2016 17:45:22 +0000
Message-ID: <20806.c263942484@nixpkgs.nixlore.dev>
In-Reply-To: <20806@nixpkgs.nixlore.dev>
References: <20806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20806#issuecomment-263942484
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe the right approach is to make `cupsd.nix` just put `SetEnv PATH /var/lib/cups/path` in the `cupsd.conf` template, and then have it also ensure that `/var/lib/cups/path` points to the correct location in the nix store?  Then CUPS can write whatever other changes it wants to its config file, while the nix expression continues to have control over the "final destination" of the path ... ?

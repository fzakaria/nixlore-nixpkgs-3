From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service is broken
Date: Sat, 10 Sep 2022 18:41:06 +0000
Message-ID: <59603.c1242785385@nixpkgs.nixlore.dev>
In-Reply-To: <59603@nixpkgs.nixlore.dev>
References: <59603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-1242785385
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently had some trouble with `NetworkManager-wait-online.service` timing out after a `nixos-rebuild switch`.

It turns out that NM was enabled by Gnome for me, so I didn't bother to enable it explicitly in my configuration.nix. After I added `networking.networkmanager.enable = true;`, the issue went away. 

I know that is not strictly the topic of the OP, but the first google result for `nixos "Failed to start NetworkManager-wait-online.service"` leads here, so I guess it's a good place to share my fix in case anyone else has noticed.

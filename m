From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The generated wpa_supplicant.conf should not be world-readable
Date: Thu, 14 May 2020 17:35:56 +0000
Message-ID: <87829.c628783480@nixpkgs.nixlore.dev>
In-Reply-To: <87829@nixpkgs.nixlore.dev>
References: <87829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87829#issuecomment-628783480
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the [option documentation](https://nixos.org/nixos/manual/options.html#opt-networking.wireless.networks._name_.psk), anything you set `psk` to will already end up in the Nix store, which is inherently world-readable, so you need to configure your network secrets in another way if you want to avoid exposing them to ordinary users. In general, any string you set in your NixOS configuration can't possibly be secret; many services support options like `passwordFile` which can be set to a path to a non-Nix-managed secret to avoid this, but not `networking.wireless.*`.

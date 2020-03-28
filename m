From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: renew after rebuild and on boot
Date: Sat, 28 Mar 2020 22:09:27 +0000
Message-ID: <81371.c605526099@nixpkgs.nixlore.dev>
In-Reply-To: <81371@nixpkgs.nixlore.dev>
References: <81371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81371#issuecomment-605526099
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt  @yegortimoshenko @worldofpeace this seems to break nixos-containers: unfortunately a `nixos-container` only has an uplink after the boot is completed[1], however this dependency assumes that during the boot an ACME cert can be (re)requested.

I'd suggest that we only add this dependency if e.g. `boot.isContainer` is false.

Any further opinions? :) 

[1] The host-side interface for a nixos-container is configured after it is started up (https://github.com/NixOS/nixpkgs/blob/90a3908ec333a47232b520d8f5c7f2680f348fea/nixos/modules/virtualisation/containers.nix#L178-L229), so the uplink is broken until the container is up. (For the record: this is a known issue and e.g. reported in #69414.)

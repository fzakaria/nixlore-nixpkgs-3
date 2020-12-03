From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Thu, 03 Dec 2020 22:06:10 +0000
Message-ID: <24374.c738348181@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-738348181
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a short look into the code and as far as [I can see](https://github.com/NixOS/nixpkgs/blob/4065a45638da05ccbd877e095cf0787a2e9a9a8c/nixos/modules/installer/tools/nixos-rebuild.sh#L474), `nixos-rebuild --rollback` uses `nix-env --rollback`, which has a [hardcoded](https://github.com/NixOS/nix/blob/8ad2c9c4b97f291982598e34530122612c580b83/src/nix-env/nix-env.cc#L1268) relative previous generation. There is also `nix-env --switch-generation` which could go to an absolute generation instead. So from what I can see, at least going to absolute generations should be relatively straight forward. For a unified interface, rollback to a fixed generation should be done with `nixos-rebuild --switch-generation <generation>` as well I think

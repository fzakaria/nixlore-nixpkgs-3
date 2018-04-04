From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: init at 0.0.1
Date: Wed, 04 Apr 2018 16:09:08 +0000
Message-ID: <38433.c378656270@nixpkgs.nixlore.dev>
In-Reply-To: <38433@nixpkgs.nixlore.dev>
References: <38433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38433#issuecomment-378656270
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft for description:

nixos-containers are based on `systemd-nspawn` and is os-level virtualization, which means that no external kernel is used to run the container. In comparison to `nixos-containers` it does not need root and is ephemeral. I called it `nixos-shell` because the semantic is similar to `nix-shell`. It looks for a `vm.nix` in the current directory, but starts a whole virtual machine instead of just setting some environment variables.

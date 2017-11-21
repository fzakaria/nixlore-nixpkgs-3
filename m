From: "tanzeelrana" <tanzeelrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Travis tests are failing due to xen not working on i686
Date: Tue, 21 Nov 2017 06:02:36 +0000
Message-ID: <23690.c345925975@nixpkgs.nixlore.dev>
In-Reply-To: <23690@nixpkgs.nixlore.dev>
References: <23690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23690#issuecomment-345925975
X-GitHub-Login: tanzeelrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tanzeel@tanzeel-HP-Compaq-dx7500-SFF:~/cardano-sl$ nix-build -A cardano-sl-static --cores 0 --max-jobs 2 --no-build-output --out-link cardano-sl-1.0
error: Package ‘rocksdb-5.1.2’ in /nix/store/vjar9blzzimkbfq1p0xmqx4jkqqhplax-61fbdb47a69f78998f55207e64122a0798047b5d.tar.gz-unpacked/pkgs/development/libraries/rocksdb/default.nix:66 is not supported on ‘i686-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)

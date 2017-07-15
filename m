From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --max-jobs 16 --cores 16 downloads sequentially
Date: Sat, 15 Jul 2017 15:51:11 +0000
Message-ID: <27400.c315543063@nixpkgs.nixlore.dev>
In-Reply-To: <27400@nixpkgs.nixlore.dev>
References: <27400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27400#issuecomment-315543063
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-install` delegates to `nix-build` and is supposed to pass along the `--max-jobs` and `--cores` options, among others. When you run `nixos-install --max-jobs 16 --cores 16`, does it pass along the aforementioned options? You can check by getting `nix-build`'s process ID and then checking `/proc/[PID]/cmdline`

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis PR builds get killed in nix-instantiate of `eval-release.nix` while building nixpkgs-tarball-17.09pre1234.abcdef.drv
Date: Wed, 22 Mar 2017 14:18:36 +0000
Message-ID: <24200.c288412699@nixpkgs.nixlore.dev>
In-Reply-To: <24200@nixpkgs.nixlore.dev>
References: <24200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24200#issuecomment-288412699
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The total virtual memory size requirement is a bit above 4GiB: 4.25 GiB VMEM is not enough, 4.5GiB is OK. GC complains about OOM at 3662MiB pure heap. I tested with ulimit, so on a 4GiB RAM VM you could use disk-backed pages for executables, but hitting OOM is still very likely. I guess people who use Nix on <6GiB RAM computers consider these computers weak and don't run pointless integrity checks there…

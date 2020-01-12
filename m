From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unknown group plugdev" errors from pkgs.libu2f-host
Date: Sun, 12 Jan 2020 23:46:42 +0000
Message-ID: <76482.c573471520@nixpkgs.nixlore.dev>
In-Reply-To: <76482@nixpkgs.nixlore.dev>
References: <76482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76482#issuecomment-573471520
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this comment](https://github.com/Yubico/libu2f-host/issues/116#issuecomment-479467266) removing `GROUP="plugdev"` breaks some non-systemd distros where nixpkgs maybe independently installed.

What are your thoughts on removing the offending rule via [`nixos/modules/services/hardware/u2f.nix`](https://github.com/NixOS/nixpkgs/blob/30ea02a6ad870a3437bec1cb3488301dc22fc712/nixos/modules/services/hardware/u2f.nix#L20)? Same approach can be taken with other `nixos/modules`. This would preserve backward compatibility with non NixOS systems.

From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on i3 config on nixos-unstable channel
Date: Sun, 06 Oct 2019 09:39:18 +0000
Message-ID: <70436.c538728425@nixpkgs.nixlore.dev>
In-Reply-To: <70436@nixpkgs.nixlore.dev>
References: <70436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70436#issuecomment-538728425
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The *i3* module starts `…/bin/i3` and optionally appends the path to your specified configuration file. However, your configured path is a relative one and was substituted within the build progress to the builder's home directory, which is `/root/`.
https://github.com/NixOS/nixpkgs/blob/4cf8a797ea59c0829ad7f9ec47e152b0795fa991/nixos/modules/services/x11/window-managers/i3.nix#L62-L64

The final path must become absolute, because just one *i3* instance will be started. So you should also specify an absolute path to your config, e.g., `/home/YOUR-USERNAME/.config/i3/config`. Consequently, I do not consider this to be a bug.

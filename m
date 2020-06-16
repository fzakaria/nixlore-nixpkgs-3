From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: fix default wallpaper
Date: Tue, 16 Jun 2020 06:37:12 +0000
Message-ID: <87623.c644562846@nixpkgs.nixlore.dev>
In-Reply-To: <87623@nixpkgs.nixlore.dev>
References: <87623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87623#issuecomment-644562846
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to just fix the path instead of using NixOS-artwork.
The main problem was that the template config is copied to user's home at first login, and without this change the Wallpaper would be set to a file in the Nix Store that is eventually GC'd (due to the hardcoded path). Now using the proper symlink from `/run/current-system/sw...`.

@jtojnar Ok for you?

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim: Configurable.nix fails with 'gdk/gdkx.h' file not found
Date: Mon, 10 Dec 2018 21:23:49 +0000
Message-ID: <47452.c445978805@nixpkgs.nixlore.dev>
In-Reply-To: <47452@nixpkgs.nixlore.dev>
References: <47452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47452#issuecomment-445978805
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's the problem, gtk is included conditionally depending on what version is requested.

https://github.com/NixOS/nixpkgs/blob/c66c46943380a2f09df07c913098f5feeae5c6cf/pkgs/applications/editors/vim/configurable.nix#L132-L133

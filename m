From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Mon, 17 Aug 2015 12:12:31 +0000
Message-ID: <8519.c131796428@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-131796428
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of the NixOS system profile (`/run/current-system/sw`), we could easily generate the `dir` file in `buildEnv` (see `nixos/modules/config/system-path.nix`), and get rid of the `info` wrapper. The only downside is that the directory won't show stuff from other profiles.

From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/make-test: don't pick up impure overlays
Date: Sun, 08 Dec 2019 07:48:23 +0000
Message-ID: <75170.c562921551@nixpkgs.nixlore.dev>
In-Reply-To: <75170@nixpkgs.nixlore.dev>
References: <75170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75170#issuecomment-562921551
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe it's a better idea to just import `../../pkgs/top-level` instead, because every time there is a new attribute added to [`impure.nix`](https://github.com/NixOS/nixpkgs/blob/9ed43c870eb1b4c1ad147288788f90709ef9f32e/pkgs/top-level/impure.nix) we need to change the arguments of all those imports again?

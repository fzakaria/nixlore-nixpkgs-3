From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Wed, 18 Sep 2019 19:40:02 +0000
Message-ID: <65698.c532835429@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-532835429
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, systemd ignores `/etc/login.defs` and instead relies on [compilation flags](https://github.com/systemd/systemd/issues/9769#issuecomment-409518586) to decide the uid pool size.

So it seems you'd have to change [this](
https://github.com/NixOs/nixpkgs/tree/c9453e32b0d33a5ec641ef923708a66da3e74001/pkgs/os-specific/linux/systemd/default.nix#L89).

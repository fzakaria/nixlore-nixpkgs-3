From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build util-linux with systemd support.
Date: Sat, 12 Dec 2015 18:22:15 +0000
Message-ID: <11637.c164174206@nixpkgs.nixlore.dev>
In-Reply-To: <11637@nixpkgs.nixlore.dev>
References: <11637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11637#issuecomment-164174206
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest thing would be to point systemd to `/run/current-system/sw/bin/<prog>` for every program in util-linux. This is already done for polkit: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L101. And for abstraction purposes it would be better to have some nixpkgs variable instead of hardcoding that path.

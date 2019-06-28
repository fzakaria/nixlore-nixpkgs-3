From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: always bring timidity dependency
Date: Fri, 28 Jun 2019 16:16:54 +0000
Message-ID: <63024.c506792131@nixpkgs.nixlore.dev>
In-Reply-To: <63024@nixpkgs.nixlore.dev>
References: <63024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63024#issuecomment-506792131
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this
1) Remove midisheetmusic and timidity with `nix-store --delete`
2) Install this change from cachix and ensure that timidity is added to store along with midisheetmusic
`sudo nix-store -r /nix/store/lqanwh2h8rmkw698rfaa68hzza3ny1vb-midisheetmusic-2.6 --option trusted-public-keys 'gnidorah.cachix.org-1:BoUbQYpEN0+l/vMirtcHnQauOyfX+WKlUJfiUdWhGmo=' --option trusted-substituters 'https://cach
e.nixos.org/ https://gnidorah.cachix.org/' --option binary-caches 'https://cache.nixos.org/ https://gnidorah.cachix.org/''`

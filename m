From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My `/nix/var/nix/gcroots/profiles` symlinks to `/mnt/nixos/nix/var/nix/profiles` instead of just `/nix/var/nix/profiles`
Date: Fri, 05 Nov 2021 21:04:38 +0000
Message-ID: <73812.c962219082@nixpkgs.nixlore.dev>
In-Reply-To: <73812@nixpkgs.nixlore.dev>
References: <73812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73812#issuecomment-962219082
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to discussion in #83207 (a duplicate), the reason this doesn't affect garbage collection is that `/nix/var/nix/profiles` is handled separately, so the link in `gcroots` is unnecessary, even though this isn't documented (NixOS/nix#3060).

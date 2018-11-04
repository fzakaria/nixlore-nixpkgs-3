From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: use `nix build` and `nix copy`
Date: Sun, 04 Nov 2018 16:29:29 +0000
Message-ID: <45919.c435683961@nixpkgs.nixlore.dev>
In-Reply-To: <45919@nixpkgs.nixlore.dev>
References: <45919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45919#issuecomment-435683961
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't work well as a separately packaged script, since it builds `nixos-rebuild` from the new nixpkgs and then re-execs it, so you'll just immediately delegate to the "real" `nixos-rebuild`.

I guess there's nothing really that can be done here unless there are some changes to the nix UI.

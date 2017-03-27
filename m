From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to rollback to 16.09
Date: Mon, 27 Mar 2017 06:10:30 +0000
Message-ID: <24375.c289362314@nixpkgs.nixlore.dev>
In-Reply-To: <24375@nixpkgs.nixlore.dev>
References: <24375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24375#issuecomment-289362314
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, crap. Looks like `<nixos>` channel pointed to 17.03, and `nixos-rebuild` didn't check the mismatch of versions with `nix-channel --list`.

Running `nix-channel --update` resolved the issue. Closing then

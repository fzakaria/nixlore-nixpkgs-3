From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application no longer in PATH, worked previously though?
Date: Sun, 23 Dec 2018 18:39:43 +0000
Message-ID: <52731.c449655934@nixpkgs.nixlore.dev>
In-Reply-To: <52731@nixpkgs.nixlore.dev>
References: <52731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52731#issuecomment-449655934
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work. Apologies for the maybe silly questions, but did you maybe put soxr in systemPackages instead of sox?

For your nix-env issue — you must have removed ~/.nix-profile at some point. Run `ln -s /nix/var/nix/profiles/per-user/$(whoami)/profile ~/.nix-profile` to fix that.

And finally, your system is on 18.03 which is no longer updated. I strongly recommend upgrading to 18.09.

From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: invoke sudo on non-root switch
Date: Wed, 28 Nov 2018 09:03:03 +0000
Message-ID: <50468.c442371225@nixpkgs.nixlore.dev>
In-Reply-To: <50468@nixpkgs.nixlore.dev>
References: <50468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50468#issuecomment-442371225
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Why was this closed? Was there some problem with it?

One benefit I see with it is that the nix build is performed as a non-privileged user. And, for example, if you use `builtins.fetchGit`, the non-privileged user's cache directory is used, instead of the root user's cache. In my case, I have `/root` on `tmpfs`, invalidating root's cache on each reboot...

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 14 Apr 2020 22:20:43 +0000
Message-ID: <83171.c613709913@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-613709913
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, looking at `man $(nix-build --no-out-link '<nixpkgs>' -A manpages)/share/man/man3/crypt.3.gz`, it seems that there's also formats with 4 `$`'s. And why should the original crypt hash and PBKDF2 fail when they could be supported? I know I asked for a regex implementation, but I didn't know it was this complex!

It might make sense to be precise with this though, since failure to check correctly could lead to users being locked out, or to users getting errors even when they have a working password. But now I'm not even sure if this is achievable at all during eval time.

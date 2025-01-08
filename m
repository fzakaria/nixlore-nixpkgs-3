From: "kastl-ars" <kastl-ars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Wed, 08 Jan 2025 15:12:12 +0000
Message-ID: <12335.c2577915889@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-2577915889
X-GitHub-Login: kastl-ars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hit me today using the same emacs configuration via home-manager on two openSUSE laptops, where one has the user from LDAP via sssd. This is the one having issues, the other (with the local one) works fine.

I'll try the `--user ""` workaround.

Edit:
I used @fredcy's workaround and created an alias for emacs, using `LD_PRELOAD=/usr/lib64/libnss_sss.so.2 emacs`. This seems to work without too many side-effects.

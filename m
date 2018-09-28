From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt_unicode: fixes annoying locale mismatch bug
Date: Fri, 28 Sep 2018 10:44:39 +0000
Message-ID: <47457.c425397456@nixpkgs.nixlore.dev>
In-Reply-To: <47457@nixpkgs.nixlore.dev>
References: <47457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47457#issuecomment-425397456
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Thanks, I learned a lot today :smile: and I agree. My solution was way too agressive for my problem. On nixos, in fact the problem does not appear because LOCALE_ARCHIVE is exported correctly. But on other distributions, the variable is not set. Asking users to do it manually is not the best way to proceed, so it should be set by default. Would it make sense to add it to .nix-profile/etc/profile.d/nix.sh or is there a better place?

**Update:** My suggestion above is not good, it might interfere with applications on the host system in a bad way. Also, the glicLocales problem in this case is linked to perl, not to urxvt directiy I think.

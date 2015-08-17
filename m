From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.isStorePath': Don't error on lists-of-derivations as input
Date: Mon, 17 Aug 2015 12:29:55 +0000
Message-ID: <9278.c131799459@nixpkgs.nixlore.dev>
In-Reply-To: <9278@nixpkgs.nixlore.dev>
References: <9278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9278#issuecomment-131799459
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin types.nix uses it to check whether something is a `package`. Because `isStorePath` throws an exception instead of returning false for lists, we get an exception instead of a friendly type-mismatch message when you put a list of things into `systemPackages`.

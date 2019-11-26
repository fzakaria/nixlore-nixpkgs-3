From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Tue, 26 Nov 2019 12:34:44 +0000
Message-ID: <74253.c558609021@nixpkgs.nixlore.dev>
In-Reply-To: <74253@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#issuecomment-558609021
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Are there valid use cases where this is not desirable? I was thinking of providing an escape hatch if there are any...

I guess a weird enough upstream build system of a reverse depedency could copy something to its own installation directory, which was OK when added (back when it was a plain file), works with absolute symlinks but might break for relative ones with some flags?

This sounds weird, but maybe something close is posible.

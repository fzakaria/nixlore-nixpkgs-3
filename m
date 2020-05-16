From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Require encryption by default
Date: Sat, 16 May 2020 08:25:40 +0000
Message-ID: <87920.c629608853@nixpkgs.nixlore.dev>
In-Reply-To: <87920@nixpkgs.nixlore.dev>
References: <87920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87920#issuecomment-629608853
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for whether encryption should be set by default: This will *only* affect people who have not touched their `settings` option at all. It isn't what upstream has set as the default obviously, but at least I don't think it's a good default.
I assume that most people, at least I do, want their torrent traffic to be encrypted unconditionally.

Also, I am pretty sure that you *can* change the default. The only defaults that do not disappear when you specify the settings as {} is umask, download-dir, and incomplete-dir. If you look at `fullSettings`, you can see that it uses `//` already, and in `a // b`, the values in `b` are prioritized.

The other issues I don't know about, unfortunately.

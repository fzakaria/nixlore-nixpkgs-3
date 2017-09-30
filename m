From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoinarmory segfaults in nixos-unstable
Date: Sat, 30 Sep 2017 23:28:50 +0000
Message-ID: <29956.c333342968@nixpkgs.nixlore.dev>
In-Reply-To: <29956@nixpkgs.nixlore.dev>
References: <29956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29956#issuecomment-333342968
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building the lib deps from source. fcgi is a git-submodule and the
rest are checked into the repo. I've already begun to try to excise them
during the patch phase:

https://github.com/elitak/nixpkgs/commit/ff1c2a919535a947cbad81201b9c9de3fd669dd2

This still yields the same problems, however, along with some new ones
(fcgi version mismatch, i think), but it's on the path to getting a cleanly
linked binary. I welcome any amendments to get this working reliably and
linked properly.

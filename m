From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 30 Sep 2020 08:05:23 +0000
Message-ID: <84189.c701232735@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-701232735
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting to v2.1.1 and changing to nodejs version 12 fixes the SCSS issue for me. This also requires changing `bcrypt_lib`'s download url from v64 to v72.

Also, is the server-yarn-packages.nix generated from the yarn.lock in the root of PeerTube? I'm having difficulty regenerating it to update PeerTube.  I think yarn-packages.nix can be removed.

The only other changes are to enable Postgres and Redis and create the Postgres database. It runs, but I haven't tested much more than that.

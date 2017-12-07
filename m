From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mstpd: svn 61 -> 0.0.5.20171113
Date: Thu, 07 Dec 2017 09:14:08 +0000
Message-ID: <32313.c349907892@nixpkgs.nixlore.dev>
In-Reply-To: <32313@nixpkgs.nixlore.dev>
References: <32313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32313#issuecomment-349907892
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using part of the git rev for the version (which is how a lot of packages are doing it admittedly), please use the date of the commit instead as ```nix-env -u``` will not otherwise see things as an update.

That also means you can get rid of the ```rev``` stuff.

So version would be ```0.0.5.20170101``` (or whatever the date is).

From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failing due to use of github's unstable archives
Date: Sun, 23 Dec 2018 00:24:01 +0000
Message-ID: <32780.c449605851@nixpkgs.nixlore.dev>
In-Reply-To: <32780@nixpkgs.nixlore.dev>
References: <32780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32780#issuecomment-449605851
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it actually uses `fetchzip`. `fetchzip` then uses `fetchurl` + unpack in `postFetch` + `recursiveHash`, so that should do the job. Live and learn.

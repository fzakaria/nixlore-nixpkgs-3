From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: fix fusermount: executable file not found
Date: Mon, 17 Jul 2017 06:28:58 +0000
Message-ID: <27437.c315676476@nixpkgs.nixlore.dev>
In-Reply-To: <27437@nixpkgs.nixlore.dev>
References: <27437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27437#issuecomment-315676476
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `fusermount` is a `SUID` executable, so `stdenv.lib.makeBinPath [fusermount]` will probably not work. Or does `ipfs` always run as root?

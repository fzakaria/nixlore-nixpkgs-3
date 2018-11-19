From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Mon, 19 Nov 2018 19:15:03 +0000
Message-ID: <50490.c440008955@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-440008955
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humm XDG_CACHE_HOME is user-specific and we want to share an identical set of wordlists among users. There is XDG_DATA_DIRS maybe...
But the XDG spec is not ubiquitous and not cross-platform (not followed on Darwin or Windows FWIW).
This is how `restic` deals with this for example: https://github.com/restic/restic/pull/1287

The nix way would really be to install it into `$out/share/amass/`
_Or_ maybe make a multi-output package and install it into `$doc` or something...

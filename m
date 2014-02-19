From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: version 1.5
Date: Wed, 19 Feb 2014 22:38:10 +0000
Message-ID: <1790.c35558742@nixpkgs.nixlore.dev>
In-Reply-To: <1790@nixpkgs.nixlore.dev>
References: <1790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1790#issuecomment-35558742
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice Instead of making checksec a kernel-based package, you can just run `modprobe configs` before running `checksec --kernel`. This way, the config will be in `/proc/config.gz` and checksec will detect it.

I guess the `modprobe configs` command can be run manually by the user, or we could somehow patch checksec to do it automatically.

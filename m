From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: WARNING: File descriptor limit 1024 is too low for production servers. At least 8192 is recommended. Fix with "ulimit -n 8192".
Date: Mon, 06 Feb 2017 02:26:01 +0000
Message-ID: <22454.c277572974@nixpkgs.nixlore.dev>
In-Reply-To: <22454@nixpkgs.nixlore.dev>
References: <22454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22454#issuecomment-277572974
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me. Is this a patch you're willing to implement yourself, along the lines of using [`LimitNOFILE`](https://search.nix.gsc.io/?q=LimitNOFILE)? Note: It would live in the `serviceConfig` and not `unitConfig` (I corrected my previous comment.)

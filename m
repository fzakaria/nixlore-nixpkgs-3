From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: WARNING: File descriptor limit 1024 is too low for production servers. At least 8192 is recommended. Fix with "ulimit -n 8192".
Date: Sun, 05 Feb 2017 20:51:59 +0000
Message-ID: <22454.c277548254@nixpkgs.nixlore.dev>
In-Reply-To: <22454@nixpkgs.nixlore.dev>
References: <22454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22454#issuecomment-277548254
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder where the balance lays of applying tuning to services by default vs. leaving it up to the user. Example, this could be easily tuned by the user via `systemd.services.caddy.serviceConfig.LimitNOFILE = 8192;` (for example.) That said, if the 8192 option really is a widely deployed default, perhaps it is appropriate to use it by default.

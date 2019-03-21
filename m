From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Thu, 21 Mar 2019 01:18:34 +0000
Message-ID: <34902.c475085306@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-475085306
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to mention another scenario here. On Debian I can modify my apache configuration files and then run a quick `apachectl configtest` to ensure I haven't made any mistakes before running `systemctl reload apache2.service`. This process is not as simple on NixOS (and straight up painful on NixOps) in that I have to make my configuration change (for example: `services.httpd.extraConfig = "bad config which will break apache";`), run `nixos-rebuild build`, get the name of the new apache configuration file, then run `apachectl configtest new-config-filename` and *hope* the changes to my system aren't dramatic enough to skew the result of apachectl.

So can the definition of a "safe" upgrade include simple file configuration change checks? Obviously it would be very valuable to prevent a system from switching to a new generation automatically if we can determine the new generation is not valid.

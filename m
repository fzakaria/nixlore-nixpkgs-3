From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename StartLimitInterval to StartLimitIntervalSec for all systemd services
Date: Fri, 10 Apr 2020 23:43:25 +0000
Message-ID: <45785.c612268015@nixpkgs.nixlore.dev>
In-Reply-To: <45785@nixpkgs.nixlore.dev>
References: <45785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45785#issuecomment-612268015
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed another detail:

`serviceConfig.StartLimitInterval` is especially annoying because even though it is now undocumented and deprecated in systemd, systemd will still give it _precedence_ over `unitConfig.StartLimitIntervalSec`.

I noticed that because my `nginx` ignored my `serviceConfig.StartLimitIntervalSec = 0;`, as the nginx NixOS module defines:

https://github.com/NixOS/nixpkgs/blob/5bca1a7664f1769678b2dd8ad0976581a86cda0a/nixos/modules/services/web-servers/nginx/default.nix#L704

(Which, in my opinion, is also a bad default, because I think that web servers should by default retry forever instead of giving up, as individual machines can always have temporary network failures, or talk to machines or infrastructure that have temporary failures, for more than 1 minute.)

(This also led me to the question of how to override systemd values so that they disappear, see #84955.)

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/window-managers/i3: write config file to `/etc/i3/config`
Date: Fri, 26 Apr 2019 19:15:27 +0000
Message-ID: <60223.c487170292@nixpkgs.nixlore.dev>
In-Reply-To: <60223@nixpkgs.nixlore.dev>
References: <60223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60223#issuecomment-487170292
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok seems as I messed up. With `configFile` being `null` an evaluation error was thrown previously. Now the config file in `/etc` will only linked if `configFile != null`.

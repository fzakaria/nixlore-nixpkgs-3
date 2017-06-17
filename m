From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Sat, 17 Jun 2017 02:28:20 +0000
Message-ID: <26632.c309187395@nixpkgs.nixlore.dev>
In-Reply-To: <26632@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#issuecomment-309187395
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RuntimeDirectory is used to store the service's PID file, and absolutely does get touched. I don't have any knowledge of whether it's needed; if you've verified that it works fine without, then it should probably be removed from the config file, too (and tested again).

I'm also in favor of a capability approach rather than the big hammer that is root, unless there's some reason that won't work.

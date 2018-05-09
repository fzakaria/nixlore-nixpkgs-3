From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] telnetd: init module
Date: Wed, 09 May 2018 06:49:14 +0000
Message-ID: <40160.c387638004@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160#issuecomment-387638004
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason telnetd can't bind even though it has the capability and though I set `Restart="always"`, the service won't restart on nixos-rebuild so it's not easy to test. It seems like busybox binds to ipv6 first so I added (locally a -b 127.0.0.1)

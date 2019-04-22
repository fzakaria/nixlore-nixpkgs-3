From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Mon, 22 Apr 2019 14:38:48 +0000
Message-ID: <60019.c485436110@nixpkgs.nixlore.dev>
In-Reply-To: <60019@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#issuecomment-485436110
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli You'll notice I removed the `openFirewall` option. I did this because

1. The port is `6789`, not `8989` like the service said.
2. The user will configure the port within the application itself so not much point to hard code an assumption like that.

I'd recommend running this for the curl test: `curl -u nzbget:tegbzn6789 127.0.0.1:6789 | grep "This file is part of nzbget. See <http://nzbget.net>."`

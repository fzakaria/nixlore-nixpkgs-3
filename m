From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Thu, 26 Oct 2017 15:48:31 +0000
Message-ID: <24476.c339710737@nixpkgs.nixlore.dev>
In-Reply-To: <24476@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#issuecomment-339710737
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I see this is probably the implementation of your [proposal](https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-231991173).

Shouldn't it be done for all services by default? It can make it much simpler to determine which services needed to be reloaded/restarted/stopped on configuration switch. The current implementation in `switch-to-implementation.pl` is really convoluted IMO.

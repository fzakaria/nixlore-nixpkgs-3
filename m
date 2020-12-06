From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: force-renewing certificates is unreasonably difficult
Date: Sun, 06 Dec 2020 14:47:43 +0000
Message-ID: <81634.c739513033@nixpkgs.nixlore.dev>
In-Reply-To: <81634@nixpkgs.nixlore.dev>
References: <81634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81634#issuecomment-739513033
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks! Sorry for not responding sooner. I read over the generated service config and the systemctl docs, and I believe you need to add the `--what=state` argument like so:

`systemctl clean --what=state acme-m1cr0man.com.service`

I believe this isn't highlighted in the nixos acme docs so I'll fix that in my next PR.

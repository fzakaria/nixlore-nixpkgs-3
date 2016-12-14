From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME stopped working in 16.09
Date: Wed, 14 Dec 2016 13:01:37 +0000
Message-ID: <21144.c267028031@nixpkgs.nixlore.dev>
In-Reply-To: <21144@nixpkgs.nixlore.dev>
References: <21144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21144#issuecomment-267028031
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/632282300a9ecbdd8506554aa04c516c64994c84/nixos/modules/services/web-servers/nginx/vhost-options.nix#L35

the following directory does not exist ^
and is not created.
Which is then used as an option for: https://nixos.org/nixos/manual/options.html#opt-security.acme.certs._name__.webroot it seems

So I manually tried:
`mkdir /var/lib/acme/acme-challenge`

and retried.

it still fails with the same error.   

https://nixos.org/nixos/manual/options.html#opt-security.acme.certs._name__.webroot says that a subdirectory `.well-known/acme-challenge` is automatically created  however, when I open
`/var/lib/acme/acme-challenge` it is empty.

So there seems to be a bug where the directory is not created

  Also http://arianvp.me/.well-known/acme-challenge gives a **404 not found**

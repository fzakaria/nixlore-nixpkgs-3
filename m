From: "ibrahimsag" <ibrahimsag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx and Acme dependency.
Date: Wed, 17 Aug 2016 07:04:38 +0000
Message-ID: <17686.c240330409@nixpkgs.nixlore.dev>
In-Reply-To: <17686@nixpkgs.nixlore.dev>
References: <17686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17686#issuecomment-240330409
X-GitHub-Login: ibrahimsag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry. I wasn't clear. Those instructions work nicely. 

This problem is about vhosts configuration in nginx module.
when i use the `enableACME` option for the vhost, it somehow can't write to `/var/lib/acme/acme-challenge` or it's writing somewhere else. My only clue is nginx access logs show that letsencrypt server tried the challenge file from `.well-known/acme-challenge/X` but got a 404 response.

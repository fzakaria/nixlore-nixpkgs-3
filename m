From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Thu, 28 Jan 2016 20:42:18 +0000
Message-ID: <12655.c176404393@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-176404393
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently deploy in 2 stages, once with http only then with https, deploying a snakeoil cert might work, too.

Also we are working nginx improvements:
https://github.com/mayflower/nixpkgs/commit/f9002c9011383594cd4a8cb968aaa8ab53fdf058
https://github.com/mayflower/nixpkgs/commit/e12b6fe880b006b56f4d4faf86fc63da7fbfdab7
https://github.com/mayflower/nixpkgs/commit/b42e7d2d067da74d0316401b6d44e2f0d70d73dc
https://github.com/mayflower/nixpkgs/commit/d8c159b7576d0cbec362fe2970d29219633afaba

nixops:
https://github.com/mayflower/mf-nixops/commit/f0ef0e9b8c18b65bb490aaa7c7da9bbee11f404b
https://github.com/mayflower/mf-nixops/commit/b7fec30f53f6d4a976282653580ab40a33a33f76
https://github.com/mayflower/mf-nixops/commit/50643e0d2ad07580972c5303e446ab03037dab0d

First deployed with forceSSL = false, then with above.

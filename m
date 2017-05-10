From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME cert renewal overwrites ownership for other certs, breaking services
Date: Wed, 10 May 2017 02:46:20 +0000
Message-ID: <25182.c300358547@nixpkgs.nixlore.dev>
In-Reply-To: <25182@nixpkgs.nixlore.dev>
References: <25182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25182#issuecomment-300358547
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I don't understand how that's a race condition; my (possibly incorrect) understanding is that the acme-challenges directory is indeed used for all vhosts, but unless the challenges issued for multiple hosts happen to collide, they will happily write alongside each other (permissions allowing, but that's not racy, AFAICT).

Incidentally, it looks like we could theoretically resolve that whole issue by using the [try_files](http://nginx.org/en/docs/http/ngx_http_core_module.html#try_files) directive in nginx.conf to tell nginx to check multiple directories for challenges, and just add on a new one for each service.  I haven't tested this in any way, but it would make it possible to, say, have each challenge directory writable only by the service that needs it, and readable by nginx.  (I suppose that still allows for a theoretical DoS since the first directory in the list can block later reads if it knows what file to write, but it's certainly better than a shared-writable directory.)

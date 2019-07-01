From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 01 Jul 2019 17:39:12 +0000
Message-ID: <60219.c507358590@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-507358590
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few problems remain (that were already present before I started coding):

1. certificates add dependencies to `nginx` and `lighttpd` even if they're not used by said services.  
Say you create a certificate, and an `nginx` vhost, but that `vhost` doesn't have `enableACME`. then `nginx` will still wait for certificates to refresh _even_ if those aren't used by nginx at all
2.  `lighttpd` seems to have no direct ACME enable support whatsoever so it seems weird to make `lighttpd.service` pull in all these certs even if it doesn't use them


Number 2. was introduced by @bjornfor in https://github.com/NixOS/nixpkgs/commit/7a0e958b972f61b23f93a8e39fee5590aec47348 

Would you mind if I remove this coupling altogether, and document instead that people
can do:
```
lighttpd.wants  =  [ "acme-${cert}.service acme-selfsigned-${cert}.service" ];
lighttpd.after = ["acme-selfsigned-${cert}.service"];
```
whenever you want to depend on certs being generated on startup?


For `nginx` we can probably do this automatically when a `vhost` has `enableACME  = true;` but lets make sure it only pulls in the certs for that specific vhost instead of _all_ certs

This will also fix https://github.com/NixOS/nixpkgs/issues/62958

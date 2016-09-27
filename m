From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink httpd subservices
Date: Tue, 27 Sep 2016 05:02:38 +0000
Message-ID: <18977.c249766978@nixpkgs.nixlore.dev>
In-Reply-To: <18977@nixpkgs.nixlore.dev>
References: <18977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18977#issuecomment-249766978
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it maybe make sense for the PHP applications to use php-fpm to decouple them from a specific HTTP server? Then an only a FCGI abstraction for every HTTP server would be needed.

That indeed sound like a good approach, the only tricky part is how to set the server configuration for the service (redirects & co). As this configuration can get pretty [verbose](https://github.com/NixOS/nixpkgs/blob/f94a806c4a91af4ef403b8202129eabfa47cba46/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix#L129-L163), it would be nice to have some mechanism to automagically set it up.

I noticed there is a [selfoss](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/selfoss.nix) service that set a php-fpm pool to be run with nginx. The service itself doesnt declare any server configuration at all so I guess it has to be done manually with `services.nginx.httpConfig`. It look like a step in the right direction.

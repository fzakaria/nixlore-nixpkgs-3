From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx.virtualHosts: invalid example
Date: Sun, 03 Sep 2017 12:04:29 +0000
Message-ID: <28926.c326800773@nixpkgs.nixlore.dev>
In-Reply-To: <28926@nixpkgs.nixlore.dev>
References: <28926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28926#issuecomment-326800773
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The addSSL is probably what you don't want, the implementation was ambiguous.. If you use `addSSL` you would expect the vhost to be the same on non-ssl which conflicts with `forceSSL` will clean up the documentation, missed that one.

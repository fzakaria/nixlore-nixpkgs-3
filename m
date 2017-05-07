From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx: Support both HTTP and HTTPS in a single virtualHost
Date: Sun, 07 May 2017 00:51:04 +0000
Message-ID: <25533.c299674993@nixpkgs.nixlore.dev>
In-Reply-To: <25533@nixpkgs.nixlore.dev>
References: <25533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25533#issuecomment-299674993
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst - Thanks for the workaround and pointer to serveraliases!  I forgot that extraConfig existed, and just didn't see serveraliases among the multitude of options nginx supports ;)

Honestly, given the amount of effort to refactor the config in a way that is backwards compatible or sufficiently better to justify breakage, I'd be happy keeping things as they are and just updating the documentation with the fact that enableSSL disables HTTP, as well as the extraConfig workaround to re-enable it.

Incidentally, while looking for related issues I found #22067; maybe if that ends up going somewhere the server-agnostic combined config could handle this issue better.  But lacking a larger change like that, I'm certainly not motivated enough to figure out a clean way to handle this.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 13 Oct 2020 12:36:06 +0000
Message-ID: <85043.c707708975@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-707708975
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That depends on a large number of factors*. If you have an important wildcard then you want to seriously consider the implications and weigh the risk. If you are using a certificate for a single domain, especially if it is provisioned by Let's Encrypt, then maybe you're much better off with the default module.

\* Are you running code as the `wwwrun` user via `mod_perl` or `mod_php` vs running code as a separate dedicated user with `cgi/cgid` or `php-fpm`? If you are running code (vs a static site), what sort of code are you running and what are the potential exploits? Are you running `httpd` in a container of some sort, or on a server that runs a ton of other services, etc...

Ultimately you need to balance the number of privilege escalation vulnerabilities that `httpd` has had and you would expect to have in the future and ask yourself what can cause more damage: a privilege escalation vulnerability when your `httpd` server runs as `root`, or a certificate having some exposure as the `wwwrun` user when scripts are being run as the `wwwrun` user.

To provide an example for both sides consider:
- if you're running `httpd` in a container with `mod_php` you should probably care less about privilege escalation vulnerabilities than sketchy scripts having full access to your ssl wildcard certificate -> you should consider running the master process as `root`
- if you're running `httpd` on a machine with 15 sites all developed internally, each with their own ssl certificate provisioned by Let's Encrypt, and each site connecting to a separate `php-fpm` instance (with a separate user to go along with that) you have much lower risk of certificates -> you should consider running the master process as `wwwrun`

I was sure to make it very easy to [switch between running the parent process as `root` or `wwwrun`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/apache-httpd/default.nix#L468-L480) because I know how important it can be to continue running a site as `root`. I maintain a reasonable number of servers running `httpd` and a significant number of them still run with the `httpd` parent process as `root`.

I hope this sufficiently addresses your concerns. Regardless, I'm happy to further discuss the implications and any concerns you continue to have.

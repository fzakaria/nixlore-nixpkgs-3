From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.24 -> 8.2.25
Date: Wed, 22 May 2019 09:43:47 +0000
Message-ID: <61843.c494731758@nixpkgs.nixlore.dev>
In-Reply-To: <61843@nixpkgs.nixlore.dev>
References: <61843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61843#issuecomment-494731758
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ircd-hybrid/ircd-hybrid/blob/8.2.25/NEWS

> -- Noteworthy changes in version 8.2.25 (2019-04-24)
> o) The 'class::number_per_ip', 'class::max_local' and 'class::max_global'
>    configuration directives have been replaced with just 'class::number_per_ip_local'
>    and 'class::number_per_ip_global'. The 'class::max_local' basically was
>    redundant as it had the same functionality as 'class::number_per_ip'
> o) Adding RESVs with wildcards no longer requires administrator privileges
> o) The 'general::ignore_bogus_ts' configuration option has been deprecated
> o) TLSv1.1 and TLSv1.0 are no longer supported and have been disabled in
>    the openssl and gnutls module
> o) Minimum supported OpenSSL version is 1.0.1f now
> o) Minimum supported GnuTLS version is 3.5.8 now
> o) The 'serverinfo::vhost' and 'serverinfo:vhost6' configuration directives have
>    been deprecated. If you need to bind() a specific address you can specify one
>    in the connect {} block
> o) The 'connect::vhost' configuration directive has been renamed to 'connect::bind'

---
Our service module template seem to use [at least one](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ircd-hybrid/ircd.conf#L722) deprecated option.

cc @7c6f434c I think you're the one who packaged it first? And maybe created the service module too

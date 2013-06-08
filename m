From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgraded openconnect to 5.01.
Date: Sat, 08 Jun 2013 20:10:57 +0000
Message-ID: <602.c19154696@nixpkgs.nixlore.dev>
In-Reply-To: <602@nixpkgs.nixlore.dev>
References: <602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602#issuecomment-19154696
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Jun 08, 2013 at 12:24:10PM -0700, Evgeny Egorochkin wrote:

> What are the purpose and the consequences of --without-openssl-version-check ?

If replaces the -D option that I removed and which was necessary to compile 5.00.

If you do not do this -D for 5.0 and --without-openssl-version-check, the compilation
report that "dtls" does not work with the current version of openconnect. This is true,
but openconnect can still be used, with the --no-dtls option to avoid the warning that dtls fails
every 5 minutes.

Cheers,
Christophe

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/602#issuecomment-19153993

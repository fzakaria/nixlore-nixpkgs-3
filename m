From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cyrus_imapd: init at 3.0.11
Date: Fri, 12 Jul 2019 07:29:30 +0000
Message-ID: <64616.c510780627@nixpkgs.nixlore.dev>
In-Reply-To: <64616@nixpkgs.nixlore.dev>
References: <64616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64616#issuecomment-510780627
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @petabyteboy why the WIP ? because of the perl issue : it can't find perl belonging to cyrus_imap or 3rd party plugins ? you might need to create an environment perl.withPackages ?
> I am loosely interested in the software (mainly because of the JMAP implementation), I wonder if you plan to add a module (which could make testing the software easier)

Yes because of the perl thing. 
When I start sieveshell, I get this:
```
Can't load '/nix/store/qv1s3nfwqdk7kncckv0mm554dm1qf5vz-cyrus-imapd-3.0.10/lib/perl5/site_perl/5.28.2/x86_64-linux-thread-multi/auto/Cyrus/SIEVE/managesieve/managesieve.so' for module Cyrus::SIEVE::managesieve: /nix/store/qv1s3nfwqdk7kncckv0mm554dm1qf5vz-cyrus-imapd-3.0.10/lib/perl5/site_perl/5.28.2/x86_64-linux-thread-multi/auto/Cyrus/SIEVE/managesieve/managesieve.so: undefined symbol: sasl_client_step at /nix/store/xnr1miqcjqsvqb6n23zavrvnnyax49bi-perl-5.28.2/lib/perl5/5.28.2/x86_64-linux-thread-multi/DynaLoader.pm line 193.
```

Some of the bin files will have to be wrapped because they are shell scripts and reference perl without an absolute path.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cyrus_imapd: init at 3.0.11
Date: Sat, 14 Dec 2019 20:45:12 +0000
Message-ID: <64616.c565751647@nixpkgs.nixlore.dev>
In-Reply-To: <64616@nixpkgs.nixlore.dev>
References: <64616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64616#issuecomment-565751647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed PERL5LIB and sieveshell can find the perl libraries in the output, but I am now stuck with a different problem I can not solve:

```
pbb@amalthea ~/p/nixpkgs> result/bin/sieveshell
Can't load '/nix/store/4g31sxc451qc2425a62cks7r0pvl0p4h-cyrus-imapd-3.0.12/lib/perl5/site_perl/5.30.1/x86_64-linux-thread-multi/auto/Cyrus/SIEVE/managesieve/managesieve.so' for module Cyrus::SIEVE::managesieve: /nix/store/4g31sxc451qc2425a62cks7r0pvl0p4h-cyrus-imapd-3.0.12/lib/perl5/site_perl/5.30.1/x86_64-linux-thread-multi/auto/Cyrus/SIEVE/managesieve/managesieve.so: undefined symbol: sasl_client_step at /nix/store/9a8q20iyq9si8f9sxm2afpd57gap4qlj-perl-5.30.1/lib/perl5/5.30.1/x86_64-linux-thread-multi/DynaLoader.pm line 193.
 at /nix/store/4g31sxc451qc2425a62cks7r0pvl0p4h-cyrus-imapd-3.0.12/bin/.sieveshell-wrapped line 65.
Compilation failed in require at /nix/store/4g31sxc451qc2425a62cks7r0pvl0p4h-cyrus-imapd-3.0.12/bin/.sieveshell-wrapped line 65.
BEGIN failed--compilation aborted at /nix/store/4g31sxc451qc2425a62cks7r0pvl0p4h-cyrus-imapd-3.0.12/bin/.sieveshell-wrapped line 65.
pbb@amalthea ~/p/nixpkgs>
```

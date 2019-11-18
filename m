From: "plutotulp" <plutotulp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spam Assassin Server: IPv6 related error in Perl when invoking sa-update
Date: Mon, 18 Nov 2019 22:16:01 +0000
Message-ID: <20450.c555234564@nixpkgs.nixlore.dev>
In-Reply-To: <20450@nixpkgs.nixlore.dev>
References: <20450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20450#issuecomment-555234564
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is maybe related: I tried running spamd, but whenever I tried connecting with spamc, these messages popped up in the journal:

```
spamd: error: Bad arg length for Socket::unpack_sockaddr_in, length is 28, should be 16 at /
nix/store/4jgv6q38ac1wsigy0gnc1x9nsfjqmby9-perl-5.30.0/lib/perl5/5.30.0/x86_64-linux-thread-multi/Socket.pm line 848
, continuing at /nix/store/rrwj9qzy96xp4z7sk58yv6w88hr0p13r-perl5.30.0-SpamAssassin-3.4.2/b
in/.spamd-wrapped line 1419.
```
and the action fails.

Fixed it by adding the Socket6 module to the buildInputs of spamassassin.

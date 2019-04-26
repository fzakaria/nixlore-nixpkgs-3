From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: disable tests on darwin
Date: Fri, 26 Apr 2019 22:55:39 +0000
Message-ID: <60193.c487225576@nixpkgs.nixlore.dev>
In-Reply-To: <60193@nixpkgs.nixlore.dev>
References: <60193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60193#issuecomment-487225576
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get `filename too long` errors in the tests when installing this locally.
```
GNUPGHOME=/private/var/folders/8k/bl8cjsgx2hn19vwkwg467s0j29fd1k/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg LC_ALL=C GPG_AGENT_INFO= top_srcdir=../.. gpg --batch --no-permission-warning \
               --import ./pubdemo.asc
gpg: keybox '/private/var/folders/8k/bl8cjsgx2hn19vwkwg467s0j29fd1k/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg/pubring.kbx' created
gpg: /private/var/folders/8k/bl8cjsgx2hn19vwkwg467s0j29fd1k/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg/trustdb.gpg: trustdb created
gpg: key 2D727CC768697734: public key "Alfa Test (demo key) <alfa@example.net>" imported
gpg: can't connect to the agent: File name too long
```
There is a limit to the length of `GNUPGHOME`. Here is a relevant bug report in Debian: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=847206

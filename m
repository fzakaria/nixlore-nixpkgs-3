From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PowerDNS builds broken
Date: Wed, 04 Sep 2019 19:34:58 +0000
Message-ID: <67601.c528052266@nixpkgs.nixlore.dev>
In-Reply-To: <67601@nixpkgs.nixlore.dev>
References: <67601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67601#issuecomment-528052266
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build with plain `openssl`:
```
configure: Features enabled
configure: ----------------
configure: Built-in modules: bind gmysql geoip godbc gpgsql gsqlite3 ldap lua mydns opendbx pipe random remote
configure: Dynamic modules: pipe
configure: 
configure: OpenSSL ecdsa: yes
configure: ed25519: yes
configure: ed448: no
configure: gost: yes
configure: SQLite3: yes
configure: Lua: lua5.2
configure: systemd: no
```
i.e. all important algos are shown there (ed448 is quite rare in practice).  13=ECDSAP256SHA256 mentioned in that PR is especially important &ndash; I think it's the most popular choice for new deployments now.  
EDIT: `nix build -f nixos/release.nix tests.powerdns.x86_64-linux` :ballot_box_with_check: 

BTW, interested people might consider the `systemd: no` part (probably just [notify support](https://doc.powerdns.com/authoritative/appendices/compiling.html#systemd-notify-support)).

_I'll wait a bit for reactions before pushing anything, as usual._

From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduroam SSL incompatibilities
Date: Sat, 31 Aug 2019 11:42:04 +0000
Message-ID: <67540.c526823789@nixpkgs.nixlore.dev>
In-Reply-To: <67540@nixpkgs.nixlore.dev>
References: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540#issuecomment-526823789
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new cache seems to be worse? Out of the 3/3 times I've restarted `wpa_supplicant` and `kresd` in different ways it has still failed.

```
➜ nixos-rebuild boot
building Nix...
building the system configuration...
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5qm4qfyjpjyn4b233qaqhvcrmndhynkb.narinfo': SSL connect error (35); retrying in 288 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/0rd3qczh48vwxn7i257v18m06pnk1224.narinfo': SSL connect error (35); retrying in 296 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/3y24xhaa6w521hi29zpx0ywm8dzbwmpw.narinfo': SSL connect error (35); retrying in 277 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5wg4mq6qwi8v4nbbmywgw3lrrbk1440j.narinfo': SSL connect error (35); retrying in 309 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/vvb51017xldpy8nqf26yr4mr132jd4x1.narinfo': SSL connect error (35); retrying in 277 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/xch46317cj0ablvkwcc9lg2vzkbsnm2i.narinfo': SSL connect error (35); retrying in 259 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/44cagxhynfzqfwclab2yynrwidp9zvk2.narinfo': SSL connect error (35); retrying in 311 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5qm4qfyjpjyn4b233qaqhvcrmndhynkb.narinfo': SSL connect error (35); retrying in 521 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/0rd3qczh48vwxn7i257v18m06pnk1224.narinfo': SSL connect error (35); retrying in 530 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/3y24xhaa6w521hi29zpx0ywm8dzbwmpw.narinfo': SSL connect error (35); retrying in 662 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5wg4mq6qwi8v4nbbmywgw3lrrbk1440j.narinfo': SSL connect error (35); retrying in 612 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/vvb51017xldpy8nqf26yr4mr132jd4x1.narinfo': SSL connect error (35); retrying in 626 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/xch46317cj0ablvkwcc9lg2vzkbsnm2i.narinfo': SSL connect error (35); retrying in 547 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/44cagxhynfzqfwclab2yynrwidp9zvk2.narinfo': SSL connect error (35); retrying in 689 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5qm4qfyjpjyn4b233qaqhvcrmndhynkb.narinfo': SSL connect error (35); retrying in 1055 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/0rd3qczh48vwxn7i257v18m06pnk1224.narinfo': SSL connect error (35); retrying in 1170 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/3y24xhaa6w521hi29zpx0ywm8dzbwmpw.narinfo': SSL connect error (35); retrying in 1235 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5wg4mq6qwi8v4nbbmywgw3lrrbk1440j.narinfo': SSL connect error (35); retrying in 1176 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/xch46317cj0ablvkwcc9lg2vzkbsnm2i.narinfo': SSL connect error (35); retrying in 1350 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/vvb51017xldpy8nqf26yr4mr132jd4x1.narinfo': SSL connect error (35); retrying in 1301 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/44cagxhynfzqfwclab2yynrwidp9zvk2.narinfo': SSL connect error (35); retrying in 1298 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5qm4qfyjpjyn4b233qaqhvcrmndhynkb.narinfo': SSL connect error (35); retrying in 2552 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/0rd3qczh48vwxn7i257v18m06pnk1224.narinfo': SSL connect error (35); retrying in 2085 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/3y24xhaa6w521hi29zpx0ywm8dzbwmpw.narinfo': SSL connect error (35); retrying in 2814 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/5wg4mq6qwi8v4nbbmywgw3lrrbk1440j.narinfo': SSL connect error (35); retrying in 2267 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/xch46317cj0ablvkwcc9lg2vzkbsnm2i.narinfo': SSL connect error (35); retrying in 2790 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/vvb51017xldpy8nqf26yr4mr132jd4x1.narinfo': SSL connect error (35); retrying in 2227 ms
warning: unable to download 'https://aseipp-nix-cache.freetls.fastly.net/44cagxhynfzqfwclab2yynrwidp9zvk2.narinfo': SSL connect error (35); retrying in 2104 ms
error: unexpected end-of-file
```

Output of `curl -v -I -6 https://cache.nixos.org/`
```
➜  curl -v -I -6 https://cache.nixos.org/
*   Trying 2a04:4e42:31::729:443...
* TCP_NODELAY set
* Connected to cache.nixos.org (2a04:4e42:31::729) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.2 (IN), TLS handshake, Certificate (11):
* TLSv1.2 (IN), TLS handshake, Server key exchange (12):
* TLSv1.2 (IN), TLS handshake, Server finished (14):
* TLSv1.2 (OUT), TLS handshake, Client key exchange (16):
* TLSv1.2 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (OUT), TLS handshake, Finished (20):
* OpenSSL SSL_connect: SSL_ERROR_SYSCALL in connection to cache.nixos.org:443
* Closing connection 0
curl: (35) OpenSSL SSL_connect: SSL_ERROR_SYSCALL in connection to cache.nixos.org:443
```

`host -t aaaa cache.nixos.org`
```
➜ host -t aaaa cache.nixos.org
cache.nixos.org is an alias for dualstack.v2.shared.global.fastly.net.
dualstack.v2.shared.global.fastly.net has IPv6 address 2a04:4e42:46::729
```

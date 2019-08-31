From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduroam SSL incompatibilities
Date: Sat, 31 Aug 2019 12:43:57 +0000
Message-ID: <67540.c526827716@nixpkgs.nixlore.dev>
In-Reply-To: <67540@nixpkgs.nixlore.dev>
References: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540#issuecomment-526827716
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this will probably be time-consuming to debug :o
If you just want a workaround I guess you could use IPv4 instead.

If you are interested and have time for it you could try to find the cause. Unfortunately I cannot help much here but I would try the following:
- Capture the packets with tcpdump (maybe there's something strange going on)
  - E.g. if you get a TCP reset from the server
- Check if `openssl s_client -connect [2a04:4e42:31::729]:443` and ` openssl s_client -connect cache.nixos.org:443` work (there are also various options that might help)
- https://github.com/curl/curl/issues/1520#issuecomment-305185326 this sounds similar (but there is no response from the server)
- Maybe there are other related OpenSSL / curl issues
- Maybe someone from your University knows something about this (maybe they have a strange middlebox that causes issues with HTTPS / TLS in special circumstances - this was e.g. a problem that delayed TLS 1.3, etc.)

Edit: And regarding the error message:

https://www.openssl.org/docs/man1.1.1/man3/SSL_get_error.html:
> SSL_ERROR_SYSCALL
> Some non-recoverable, fatal I/O error occurred. The OpenSSL error queue may contain more information on the error. For socket I/O on Unix systems, consult errno for details. If this error occurs then no further I/O operations should be performed on the connection and SSL_shutdown() must not be called.

> This value can also be returned for other errors, check the error queue for details.

From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Mon, 18 Nov 2019 20:19:26 +0000
Message-ID: <73258.c555191676@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-555191676
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing the working and broken version:

```
[nix-shell:~/mariadb-connector-odbc]$ ldd ./libmaodbc.so 
	linux-vdso.so.1 (0x00007ffe486f1000)
	libodbcinst.so.2 => /nix/store/fygii2v96qmidq9pqhmhhvvcymly3233-unixODBC-2.3.7/lib/libodbcinst.so.2 (0x00007f9cc3ffb000)
	libm.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libm.so.6 (0x00007f9cc3e65000)
	libdl.so.2 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libdl.so.2 (0x00007f9cc3e60000)
	libpthread.so.0 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libpthread.so.0 (0x00007f9cc3e3f000)
	libc.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libc.so.6 (0x00007f9cc3c89000)
	libssl.so.1.1 => /nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib/libssl.so.1.1 (0x00007f9cc3bf1000)
	libcrypto.so.1.1 => /nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib/libcrypto.so.1.1 (0x00007f9cc3908000)
	/nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f9cc40c0000)

[nix-shell:~/mariadb-connector-odbc]$ ldd /nix/store/86jw4jli9f51d89scjnm8r9as9x7yf2l-mariadb-connector-odbc-3.1.2/lib/libmaodbc.so 
	linux-vdso.so.1 (0x00007ffc8f7fb000)
	libodbcinst.so.2 => /nix/store/fygii2v96qmidq9pqhmhhvvcymly3233-unixODBC-2.3.7/lib/libodbcinst.so.2 (0x00007fc546c23000)
	libm.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libm.so.6 (0x00007fc546a8d000)
	libssl.so.1.1 => /nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib/libssl.so.1.1 (0x00007fc5469f7000)
	libcrypto.so.1.1 => /nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib/libcrypto.so.1.1 (0x00007fc54670e000)
	libc.so.6 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libc.so.6 (0x00007fc546558000)
	libdl.so.2 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libdl.so.2 (0x00007fc546551000)
	libpthread.so.0 => /nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib/libpthread.so.0 (0x00007fc546530000)
	/nix/store/qb6k4hp7gk331x9fydw0w7qj4dv09bwz-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fc546cde000)
```

Doesn't look like that's the problem.

From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 29 Dec 2015 18:50:59 +0000
Message-ID: <11798.c167852090@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167852090
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the `.drv` because,

```
$ nix-store -q --tree /nix/store/i8lvwn55nbynswx6wdsvw4bvj8aw0scg-stdenv-darwin
/nix/store/i8lvwn55nbynswx6wdsvw4bvj8aw0scg-stdenv-darwin
error: path ‘/nix/store/i8lvwn55nbynswx6wdsvw4bvj8aw0scg-stdenv-darwin’ is not valid
```

I can read the `out` paths from the mentioned derivations and query them, but is there a faster way of doing so?

ETA: Doing some manual spelunking of that nature, `gnutar` pulls in `gettext` which pulls in `bootstrap-tools`.

```
$ nix-store -q --tree /nix/store/7n98nlx182idn240xiyq7w9qb9w5wap9-gnutar-1.28
/nix/store/7n98nlx182idn240xiyq7w9qb9w5wap9-gnutar-1.28
+---/nix/store/ifbd63z0c0fbjnax9pkm9dfxb21smpna-Libsystem-1197.1.1
|   +---/nix/store/ifbd63z0c0fbjnax9pkm9dfxb21smpna-Libsystem-1197.1.1 [...]
+---/nix/store/a0lwyng6d16r6pn8zdr210nb3kr1cswi-gettext-0.19.6
|   +---/nix/store/7l8l3sp3wk0idx0191qhn4hvdvx0wznq-bootstrap-tools
|   |   +---/nix/store/7l8l3sp3wk0idx0191qhn4hvdvx0wznq-bootstrap-tools [...]
|   +---/nix/store/ifbd63z0c0fbjnax9pkm9dfxb21smpna-Libsystem-1197.1.1 [...]
|   +---/nix/store/jnfjlpdqjwryz8j2mbhkhfww5vn9vw35-libiconv-41
|   |   +---/nix/store/ifbd63z0c0fbjnax9pkm9dfxb21smpna-Libsystem-1197.1.1 [...]
|   |   +---/nix/store/jnfjlpdqjwryz8j2mbhkhfww5vn9vw35-libiconv-41 [...]
|   +---/nix/store/xyblkw6p667hdsf5klcf4n6m1wfv702q-libc++-3.6.2
|   |   +---/nix/store/ifbd63z0c0fbjnax9pkm9dfxb21smpna-Libsystem-1197.1.1 [...]
|   |   +---/nix/store/jw5g3f1519fq0v9x66dsl17h2lwv2ync-libc++abi-3.6.2
|   |   |   +---/nix/store/ifbd63z0c0fbjnax9pkm9dfxb21smpna-Libsystem-1197.1.1 [
|   |   |   +---/nix/store/jw5g3f1519fq0v9x66dsl17h2lwv2ync-libc++abi-3.6.2 [...
|   |   +---/nix/store/xyblkw6p667hdsf5klcf4n6m1wfv702q-libc++-3.6.2 [...]
|   +---/nix/store/a0lwyng6d16r6pn8zdr210nb3kr1cswi-gettext-0.19.6 [...]
+---/nix/store/7n98nlx182idn240xiyq7w9qb9w5wap9-gnutar-1.28 [...]
```

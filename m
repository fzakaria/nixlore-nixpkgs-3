From: "Rijndael1998" <Rijndael1998@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Tue, 23 Jul 2024 15:50:32 +0000
Message-ID: <66716.c2245618144@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-2245618144
X-GitHub-Login: Rijndael1998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still affects me, but I'm not on MacOS.
```
[r@Smol:~]$ nix-shell -p curl --pure

[nix-shell:~]$ curl https://google.com
curl: (77) error setting certificate file: /no-cert-file.crt

[nix-shell:~]$ 
exit

[r@Smol:~]$ curl https://google.com
<HTML><HEAD><meta http-equiv="content-type" content="text/html;charset=utf-8">
<TITLE>301 Moved</TITLE></HEAD><BODY>
<H1>301 Moved</H1>
The document has moved
<A HREF="https://www.google.com/">here</A>.
</BODY></HTML>

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.3109.74435c9234c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05-small, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Note: the only unstable package on my system is Joplin.

[>For others finding this: you can also add `cacert` as a package to load—`nix-shell --pure curl cacert` works](https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-883399373)

This does work:
```
[r@Smol:~]$ nix-shell --pure -p curl -p cacert

[nix-shell:~]$ curl https://google.com
<HTML><HEAD><meta http-equiv="content-type" content="text/html;charset=utf-8">
<TITLE>301 Moved</TITLE></HEAD><BODY>
<H1>301 Moved</H1>
The document has moved
<A HREF="https://www.google.com/">here</A>.
</BODY></HTML>
```

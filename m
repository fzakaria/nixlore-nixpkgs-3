From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: fix fusermount: executable file not found
Date: Mon, 17 Jul 2017 07:56:40 +0000
Message-ID: <27437.c315688929@nixpkgs.nixlore.dev>
In-Reply-To: <27437@nixpkgs.nixlore.dev>
References: <27437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27437#issuecomment-315688929
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the pre fixup hook, it does not find the ipfs binary. Is this the right hook to use or I missed something?

```nix
nativeBuildInputs = [ makeWrapper ];
preFixup = ''
  wrapProgram $out/bin/ipfs --prefix PATH : "${stdenv.lib.makeBinPath [ fuse ]}"
'';
```

```
post-installation fixup
mv: cannot stat '/nix/store/hcvhgkp6zvkydzj2ssx0a2myxjzp5dr0-ipfs-0.4.10/bin/ipfs': No such file or directory
```

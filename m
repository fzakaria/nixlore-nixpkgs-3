From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Tue, 26 Mar 2019 16:12:14 +0000
Message-ID: <58056.c476724729@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-476724729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also add musl to the list:

```
$ echo 'void main() { printf("%p\n", malloc(0)); }' | nix-shell -p musl --command 'musl-gcc -o main -xc -'
$ ./main
0x2118020
```

Then most cross-compiling use-cases should be covered.

```
hostPlatform.libc == "glibc" || hostPlatform.libc == "musl";
```

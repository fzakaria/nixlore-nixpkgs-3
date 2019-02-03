From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: 1.11.4 -> 1.11.5
Date: Sun, 03 Feb 2019 10:24:11 +0000
Message-ID: <54658.c460039751@nixpkgs.nixlore.dev>
In-Reply-To: <54658@nixpkgs.nixlore.dev>
References: <54658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54658#issuecomment-460039751
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd inspect your `which -a go`.
```
$ git checkout 2ff7ef373e5
$ nix build -f . go
$ ls -l ./result
[...] ./result -> /nix/store/rryygxmcqqc9l2vvrl475l3h3zxb1x8c-go-1.11.5
$ ./result/bin/go version
go version go1.11.5 linux/amd64
```

From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Sun, 17 May 2015 14:57:45 +0000
Message-ID: <7823.c102811815@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-102811815
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jingoo` fails during installation. You need something like that:

```
preInstall = "mkdir -p $out/bin";
installFlags = "BINDIR=$(out)/bin";
```

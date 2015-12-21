From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python pyqt5: fails to build since qt5 updates
Date: Mon, 21 Dec 2015 13:39:05 +0000
Message-ID: <11856.c166307986@nixpkgs.nixlore.dev>
In-Reply-To: <11856@nixpkgs.nixlore.dev>
References: <11856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11856#issuecomment-166307986
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that a file is being truncated:

```
{standard input}: Assembler messages:
{standard input}:250403: Warning: end of file not at end of a line; newline inserted
{standard input}:250468: Error: unknown pseudo-op: `.sectio'
```

I can't reproduce this failure locally. It must be a problem with the build machine.

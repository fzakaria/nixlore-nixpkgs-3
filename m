From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: allow installing multilib glibc
Date: Thu, 03 Dec 2015 15:06:01 +0000
Message-ID: <11430.c161668368@nixpkgs.nixlore.dev>
In-Reply-To: <11430@nixpkgs.nixlore.dev>
References: <11430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11430#issuecomment-161668368
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for this? If you really need this, you can always do something like

```
environment.systemPackages = mkBefore [ glibc_multi ];
```

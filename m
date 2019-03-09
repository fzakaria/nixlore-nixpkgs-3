From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 09 Mar 2019 20:39:00 +0000
Message-ID: <56227.c471219985@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-471219985
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>>  `extraScope` should be function type, similar to `packageOverrides`.
>>> The example below doesn't work...
>> What example? I fear by making it into a function we might end up with `extraScopeOverlays` or something.
>
> example is 
> ```
> {
>    openssl = libressl;
> }
> ```
> but `libressl` is unknown at this time. So all we can do is assign plain Nix types, cannot assign packages.

But you can do

```
nixpkgs.config = { pkgs, ... }: { extraScope = { openssl = pkgs.libressl; } };
```

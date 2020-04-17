From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.make: 2.7.0 -> 2.8.0
Date: Fri, 17 Apr 2020 13:40:35 +0000
Message-ID: <85400.c615250322@nixpkgs.nixlore.dev>
In-Reply-To: <85400@nixpkgs.nixlore.dev>
References: <85400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85400#issuecomment-615250322
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:
> 
> - bookworm
> - unar

Errors are:

For `unar`:

```
In file included from CSByteStreamHandle.m:1:
In file included from ./CSByteStreamHandle.h:1:
In file included from ./CSStreamHandle.h:1:
In file included from ./CSHandle.hIn file included from In file included from CarrylessRangeCoder.m::CSBlockStreamHandle.m:11:
:
In file included from ./CSBlockStreamHandle.hIn file included from /nix/store/h3hjgzri5avnnrzgxbkxvp04qqg7k3pq-gnustep-base-1.26.0/include/Foundation/Foundation.h:1:
In file included from ./CSStreamHandle.h:1:
In file included from ./CSHandle.h:1:
In file included from /nix/store/h3hjgzri5avnnrzgxbkxvp04qqg7k3pq-gnustep-base-1.26.0/include/Foundation/Foundation.h:30:
/nix/store/h3hjgzri5avnnrzgxbkxvp04qqg7k3pq-gnustep-base-1.26.0/include/GNUstepBase/GSVersionMacros.h:295:8: error: "Your gnustep-base was configured for the objc-nonfragile-abi but you are not using it now."
:30#      error "Your gnustep-base was configured for the objc-nonfragile-abi but you are not using it now."
       ^
```

Same `#error` for `bookworm`.

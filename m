From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.architecture: fix sandbox build
Date: Sat, 16 Feb 2019 20:00:13 +0000
Message-ID: <55784.c464378935@nixpkgs.nixlore.dev>
In-Reply-To: <55784@nixpkgs.nixlore.dev>
References: <55784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55784#issuecomment-464378935
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandboxing has been disabled for a while now. I've been spending some time on getting it back into shape with a slightly more relaxed approach that avoids the current problems with frameworks and hydra.

```
extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib
```

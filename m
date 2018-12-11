From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic fix for macOS
Date: Tue, 11 Dec 2018 21:21:02 +0000
Message-ID: <51881.c446366327@nixpkgs.nixlore.dev>
In-Reply-To: <51881@nixpkgs.nixlore.dev>
References: <51881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51881#issuecomment-446366327
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not. The cctools as may only support arm32:

https://github.com/tpoechtrager/cctools-port/blob/f53c6186393915ba9bff287f18769f9e14ec02e6/cctools/as/driver.c#L257-L283

We can make this flag conditional on !stdenv.targetPlatform.isAarch64.

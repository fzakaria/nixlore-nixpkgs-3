From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sun, 23 Dec 2018 17:37:58 +0000
Message-ID: <52419.c449652491@nixpkgs.nixlore.dev>
In-Reply-To: <52419@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#issuecomment-449652491
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The interpreter looks to be fine. Any idea on how to put gcc on a higher priority than glibc for autoPatchelfHook?

There is no direct way to assign priorities, but you can give a dependency precedence over others by using `addAutoPatchelfSearchPath "$gcclibs"` before `postFixup`.

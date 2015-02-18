From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-pkg: you don't have permissions to modify this file.
Date: Wed, 18 Feb 2015 19:45:40 +0000
Message-ID: <6419.c74933835@nixpkgs.nixlore.dev>
In-Reply-To: <6419@nixpkgs.nixlore.dev>
References: <6419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6419#issuecomment-74933835
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it, thanks for the quick reply, indeed it works with more libraries :)

2015-02-18 20:42 GMT+01:00 Peter Simons notifications@github.com:

> This is a bug in the ghcWithLibraries function I've been meaning to fix
> but haven't gotten around to yet. The problem is that you have only _one_
> library in that packet list (cabal-install is a tool but no library), and
> the wrapper function doesn't deal gracefully with that case. It sounds
> silly, I know, but you can remedy that issue by (a) adding a second library
> to the environment, say ghc-paths, or by (b) removing cabal-install.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6419#issuecomment-74933298.

From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: explicitly load kernel modules
Date: Sat, 18 Jan 2020 17:11:21 +0000
Message-ID: <76487.c575919237@nixpkgs.nixlore.dev>
In-Reply-To: <76487@nixpkgs.nixlore.dev>
References: <76487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76487#issuecomment-575919237
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it may be that veth is not the only one needed. 

Yes, there probably are others needed but I don't know of a method to discover them. Most people aren't going to notice, even with `lockKernelModules` enabled, because they're loaded as side effects of other packages.

> I would actually only load the modules if security.lockKernelModules is enabled. People might not use all kernel modules listed here. Or does this only white-list allowed modules instead of actually loading them?

This does load them but the absence of this particular module breaks the most basic of docker usage so it needs to be loaded when the docker module is enabled.

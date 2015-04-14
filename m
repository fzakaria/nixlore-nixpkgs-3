From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Tue, 14 Apr 2015 22:18:19 +0000
Message-ID: <7354.c93089865@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-93089865
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I found the source of the issue.  I will make a patch tomorrow as I have to catch a train.
To make it short, in `sshd.nix` we map the result of  `listenAddresses` with a function which explictly expects 2 arguments, but no `_module` argument.

The solution is to strip the `_module` attribute, or to use ellipsis.

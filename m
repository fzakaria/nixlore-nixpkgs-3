From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Tue, 14 Apr 2015 22:21:10 +0000
Message-ID: <7354.c93091655@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-93091655
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My failure didn't explicitly touch sshd but I did have a an extraUsers
entry with an ssh key. Would that also infinitely recurse?

On Tuesday, April 14, 2015, Nicolas B. Pierron notifications@github.com
wrote:

> Ok, I think I found the source of the issue. I will make a patch tomorrow
> as I have to catch a train.
> To make it short, in sshd.nix we map the result of listenAddresses with a
> function which explictly expects 2 arguments, but no _module argument.
> 
> The solution is to strip the _module attribute, or to use ellipsis.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-93089865.

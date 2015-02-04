From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] New darwin stdenv
Date: Wed, 04 Feb 2015 16:12:13 +0000
Message-ID: <6131.c72883259@nixpkgs.nixlore.dev>
In-Reply-To: <6131@nixpkgs.nixlore.dev>
References: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72883259
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, no more dependencies in pure-Darwin, except when you start depending
on Mac-specific stuff (not needed for stdenv or most Unix tools). When you
do use Mac-specific stuff, pure-Darwin takes care of downloading the
command-line SDK for you, so regardless, there should be no need for
"install XYZ before you do something on nix", ever.

On Wednesday, February 4, 2015, Eric Seidel notifications@github.com
wrote:

> Do you have the command-line tools installed? We only look for system
> libraries in /usr at the moment. I believe the pure-darwin branch will
> remove this dependence on the CLI tools, but I'm a bit out of the loop
> there.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72882636.

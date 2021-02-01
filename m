From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All options should have types
Date: Mon, 01 Feb 2021 16:49:47 +0000
Message-ID: <76184.c770996622@nixpkgs.nixlore.dev>
In-Reply-To: <76184@nixpkgs.nixlore.dev>
References: <76184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76184#issuecomment-770996622
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this change will have one downside. Some options might be taking function as an argument. In these cases the underlying implementation within module does the passing of value into this function. Many of these functions are not covered by test suite and will fail during rebuild of systems while not being fixable by users without defining overlays. I think errors like can happen way too easily. See for instance [#111451 (comment)](https://github.com/NixOS/nixpkgs/pull/111451#discussion_r567434993)
> 
> I'm not saying that I'm strictly against these changes but I think we need to take this to account and try to minimize the risk of introducing similar regressions. Putting runtime type checks on options is simply not like turning nix to statically typed language.

I actually have only encountered a handful of options like this, I reverted changes where I probably did the same error. Let's see what the solution for the xmonad issue is going to be an see if we can apply that to the last remaining options.

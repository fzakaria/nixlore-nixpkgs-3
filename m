From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sat, 19 Mar 2016 18:15:16 +0000
Message-ID: <14053.c198760667@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-198760667
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I'm adding the concerns [raised by @nbp](https://github.com/NixOS/nixpkgs/commit/0f0805b51ad651f9f75e858edb77cf3a078f402d#commitcomment-16773390) here:

> This patch adds ambiguous behaviour in the way options are processed. One simple value can  change the way all other values are interpreted without any warning.
> 
> ```
> foo = {
>   value = 42;
> };
> ```
> 
> from one module can make the change the semantic of value if it is defined in both submodules.
> 
> If we are going to do so, I think the merge function should ensure that the set of options are completely disjoint.
> 
> In the mean time, I do not think this is a good idea, and suggest we should not accept this patch.
> Also, why did this patch went into master without requesting a review?

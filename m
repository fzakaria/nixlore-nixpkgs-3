From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 07 Mar 2020 17:44:26 +0000
Message-ID: <68115.c596119849@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-596119849
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, now that I see #68116 , I can see you wrote there:
> 
> > I tried making a package that depends on GlibObjectIntrospection, and got the following error at runtime:
> > ...
> 
> Meaning that the failure of the tests _correctly_ indicates the package is broken. I'd remove `doCheck = false;` and add to `meta`:
> 
> ```
>     broken = true;
> ```
> 
> And put that nice comment you added before `doCheck`, there.

Agreed, I was trying to say that the tests failing was a good thing because the package actually appears to be broken. I've now reverted the `doCheck = false`, marked it as broken, and moved the comment. Thanks for your guidance on this.

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github's response to the issues with the CocoaPods repository may be relevant to this repository
Date: Thu, 10 Mar 2016 03:34:31 +0000
Message-ID: <13774.c194644274@nixpkgs.nixlore.dev>
In-Reply-To: <13774@nixpkgs.nixlore.dev>
References: <13774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13774#issuecomment-194644274
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe our typical workflows do _not_ include very frequent clones/fetches. (I discount active contributors, but there will likely never be more than thousands of those.)
> 
> It seems to me personally that CocoaPod wasn't using git in a fitting/efficient way. In any case, I believe NixOS.org is rather far from having similar problems and it shouldn't be hard to cope with them in case they appear in (far) future.

As far as I understand, the things CocoaPods done wrong (according to 
GitHub) are:
1. Not having a way for the end users to use CocoaPods without checking
   out from Git (Nix has channels)
2. Having thousands subdirectories as a flat structure inside one 
   directory (we have our hierarchical classification, and if we abandon it
   I hope we just switch to the `n/ng/nginx` approach)
3. Having periodic fetches into a shallow checkout. I think we never
   encouraged this specific usage pattern and have not encoded it into any
   scripts.
4. Using Git in an append-only way with adding new versions instead of 
   ever updating any packages.
5. Not using a preview API to check whether there are any changes to
   fetch before fetching. I am not sure if trying to update NixPkgs and not
   getting any new commits because the checkout is already fresh enough is
   widespread.

Given our much smaller userbase, I also think going through the
checklist should be enough…

I have no idea about the preview API and adding support for it, though.

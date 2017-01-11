From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Wed, 11 Jan 2017 21:04:00 +0000
Message-ID: <21734.c271993706@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271993706
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @DavidEGrayson, that's a good summary.

Focussing more specifically on tool's chances of landing, there have been a number of specific objections so far:

 - dislike for there being two files (default.nix and src.json) which is detremental to being able to read a package at a glance, and unpleasant for aesthetic reasons. (Note: I haven't heard that there's a performance impact to having more files in nixpkgs, but it's possible)

 - dislike for JSON. Some people believe it's desirable to update .nix syntax in line, and others believe it's easy (there is some overlap, but not all who believe it's desirable believe it's easy). It's definitely possible as update-nix-fetchgit proves, but I don't think anyone could possibly claim it's as easy as simple as generating JSON, which is a oneliner in most languages.

 - not ubiquitous enough. Some would prefer to see update logic in the fetcher itself, rather than opt-in per package. I think that may be a good goal for the future, but is not appropriate until most people agree on which update strategy is correct. I don't think we're there yet.

----

I'm willing to admit that it's not the perfect tool for updating source code, but I believe it can be a very useful one to some people. If nixpkgs maintainers don't believe it should be the recommended tool, then I'm fine with that and I'm happy to let maintainers (and reviewers) make up their own mind about what's the best approach for the packages they manage. But given that (as far as I know) no such recommended tool exists yet, is there all that much harm in adding this tool for those who wish to use or improve it?

Some future improvements may even involve the ability to update `.nix` files in place, which would address the majority of the objections so far. I don't personally believe it's worth the effort involved to implement a nix AST parsing and editing library in python (my language of choice for these sorts of things), but clearly others have different preferences. Withholding imperfect tools from nixpkgs seems like a high bar to set, and it's much more likely to see improvements if people can actually use it.

----

I'm also happy to do any of these changes to make it more obvious that this tool is a thing which you can use if you want to, but is not endorsed as the One True Way to update sources:

 - rename it to something less canonical-sounding than "nix-prefetch-source" (if you have ideas?)
 - move the `importSource` helper into a passthru attribute of the package instead of directly in `lib`
 - move the source code to my own repository, and simply add it as if it were any other package

Would that help this PR be acceptable for merging into master?

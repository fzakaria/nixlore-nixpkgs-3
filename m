From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 29 Nov 2012 13:35:07 +0000
Message-ID: <185.c10847204@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10847204
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cillianderoiste notifications@github.com writes:
> 
> > I've checked the hydra build logs for the list of jobs which fail in
> > python-rework but aren't in trunk:
> > https://gist.github.com/4157564#gistcomment-609619
> > 
> > I don't see any python related breakage there.
> 
> Well, the one that needed preConfigure should still be broken, as I only
> reverted your commit, but failed to deliver the preConfigure fix in
> buildPythonPackage.

Sorry, this isn't related, so I should be more clear: 

I had already checked the packages which build in hydra trunk but fail in python-rework, so yesterday I also checked the packages which break in python-rework but which aren't built in hydra trunk. Many of them fail because the source is no longer available at the URL, some also have compilation errors, but nothing looks like it is related to the rework changes. I think we could safely remove all of these jobs (about 200 in total) from the hydra expression for python-rework. 

I didn't look at the configurePhase stuff, and I still don't understand why setuptools is now required for some packages.

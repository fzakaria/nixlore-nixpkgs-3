From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: autogenerate PyPI source data (2)
Date: Wed, 11 May 2016 14:28:16 +0000
Message-ID: <15007.c218476445@nixpkgs.nixlore.dev>
In-Reply-To: <15007@nixpkgs.nixlore.dev>
References: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007#issuecomment-218476445
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  GitHub
> >  you're crazy :)

We have a lot of packages in here that get their archives from GitHub, so why not? :-) I don't mean building all of GitHub ;-)

> I will start by exporting everything and see how much data it would amount to.

Once I extracted for all packages on PyPI the name, versions, descriptions, license and the resulting JSON was 156 MB (https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-164247730). That's something we don't want to. Of course, there's a lot of rubbish on PyPI that would never find its way into Nixpkgs anyway. 

I think we have something like 1000 Python packages, so I guess it would be something between 500 KB and 1 MB, mostly depending on whether you would include the `longDescription`. It's not so much, and it also wouldn't grow as fast compared to say Haskell.

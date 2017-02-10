From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: build -fresh as well
Date: Fri, 10 Feb 2017 11:29:22 +0000
Message-ID: <22619.c278921491@nixpkgs.nixlore.dev>
In-Reply-To: <22619@nixpkgs.nixlore.dev>
References: <22619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22619#issuecomment-278921491
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Building libreoffice takes a lot of time. The way I understand it, ```lowPrio``` makes hydra not build libreoffice-fresh (only -still).

No, not building is about `hydraPlatforms`.

`lowPrio` is about resolving conflicts in case someone installs both 
versions of LibreOffice.

There is some support for only having one version of everything in
NixPkgs, and there are some resource management considerations (which
change all the time as the package set grows but infrastructure also
changes).

I try to make sure both versions build, so building on Hydra shouldn't
create a lot of new failures. I actively work for having both
expressions up to date, and right now they seem to be OK.

I am not willing to make the resoure allocation decision of building
both versions unilaterally, though.

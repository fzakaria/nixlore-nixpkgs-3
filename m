From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: #64340 building python wheels in non-standard store
Date: Sat, 06 Jul 2019 08:10:40 +0000
Message-ID: <64351.c508906860@nixpkgs.nixlore.dev>
In-Reply-To: <64351@nixpkgs.nixlore.dev>
References: <64351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64351#issuecomment-508906860
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to change it. Do you want me to squash?

Yes, please.

> does it actually matter what the directory is called?

The `installPhase` requires the wheel to be in the dist folder and to have a certain name. 

>  And could we get a name from attrs?

There is the ${src} attribute, but we now use the shell variable $src which should be the same. I see no reason for changing that.

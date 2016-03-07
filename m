From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 15:43:37 +0000
Message-ID: <12962.c193305103@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193305103
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds to me like you want multiple, distinct sets for MELPA, MELPA Stable, etc. Would that solve this issue for you?

I would like to use the latest unstable version of everything, and stable versions provide merely a fallback for those attributes that don't exist in the unstable package set (assume such a case exists), i.e. the callPackage scope should be `melpaStable // melpa`.

Then it would also be nice to have a "stable" package set where unstable packages are used only if they don't have a corresponding release in stable, i.e. the callPackage scope should be `melpa // melpaStable`.

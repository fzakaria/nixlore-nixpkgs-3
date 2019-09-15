From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.massiv: mark unbroken
Date: Sun, 15 Sep 2019 06:15:33 +0000
Message-ID: <68536.c531538111@nixpkgs.nixlore.dev>
In-Reply-To: <68536@nixpkgs.nixlore.dev>
References: <68536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68536#issuecomment-531538111
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Thanks for checking. Indeed, `scheduler` needs to be marked unbroken too. I checked this now by removing `broken=true` from these `massiv*` packages from `hackage-packages.nix` manually and then trying to build them without allowing building of broken packages. It complained about `scheduler` and after removing broken mark from that package, all these three packages started to build. Perhaps the video instructions were missing this (or I missed this step), but obviously it's important to check that none of the dependencies are broken either. Written instructions in the documentation might be a good idea.

I now unmarked scheduler being broken.

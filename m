From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Sat, 19 Mar 2016 19:36:02 +0000
Message-ID: <13939.c198774986@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-198774986
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I want to make python packages from Nixpkgs available to use in a ipython notebook.

That's a very common use case. I'm using packages from Nixpkgs as well as some locally defined packages in combination with the notebook.

> I want to be able to add/remove packages for this ipython environment without restarting the server 

That is not going to be possible with Nix. With Nix you declare an environment along with a set of packages. If you work with Python you create an environment that has access to certain packages. This environment depends on those packages. If the set of packages changes. the environment changes and thus has to be rebuilt and the server restarted. What you describe can only be done in an impure way.

`nix-shell` pulls in what it needs to get you the environment you requested, just like any command that triggers `nix-build`. If you specify that you want an environment with a set of packages, then it only pulls in those packages and its run-time dependencies, but _not_ its build-time dependencies. Unless of course the packages need to be build first, in which case you can garbage-collect the build-time dependencies after your packages have been build.

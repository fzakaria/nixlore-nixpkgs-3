From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Sun, 25 Nov 2018 03:00:49 +0000
Message-ID: <50900.c441411629@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441411629
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My plan for libcondordrmaa was to provide a "setupHook" that would set DRMAA_LIBRARY_PATH environment variable. That should provide a matching functionality without need to patch pythonPackages.drmaa.

In the end this fairly similar to the approach I proposed earlier: in the end I want to have a sensitive default (that can be easily changed using the override mechanism in `nixpkgs`).

> Unfortunately simply nailing pythonPackages.drmaa to libcondordrmaa will not achieve this. The iceberg goes a bit further down to packaging HTCondor itself. Also, most people don't run their own batch systems, they use systems run by others (universities, government, private companies). Those systems usually run without any help of NixOS, so the purity of the environment will have some natural boundaries.

I partially agree. Of course we can't ensure purity in distributed systems, especially if most (or all) of the systems don't run Nix(OS).

But here we're talking about some bindings to talk to any `drmaa` API using Python, right? And such a binding doesn't serve any purpose if there's no library to bind available.

The reason why I brought in explicit dependencies (for purity) is that I'd like to see a setup, where the user of any `drmaa` implementation using this bindings can specify which implementation (packaged with Nix) shall be used.

In this case we would've achieved the following goals:

* Providing a working module by default
* Avoiding misunderstandings when having several `drmaa` libraries (a global one, maybe managed by a different package manager) and one packaged with Nix in the build environment.

I guess I got your point and hope that I made my problem with this patch a bit clearer :)

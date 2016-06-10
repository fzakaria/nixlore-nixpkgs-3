From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 13:05:50 +0000
Message-ID: <16103.c225176686@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225176686
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In what cases do you find yourself re-using the "out" of a binary package ? I would prefer if the `goPackage` had a flag to say if the package is meant for consumption by other go packages or just as a binary to be installed by the user.

IMO the `<lang>`Package is a bad form. Not all projects are clearly defined, some use multiple languages. If there are conflicts in package names then we have to resolve them on the top-level anyways. The goPackages was useful when we wanted to share dependencies (explicitly) between executable but we found that to be impractical (because of combinatoric complexity). Haskell is a bit different because they has pre-defined sets of dependencies that work together (and even them are moving away from hosting multiple of those sets).

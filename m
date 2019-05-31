From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: init at v0.4.1
Date: Fri, 31 May 2019 11:44:19 +0000
Message-ID: <62289.c497679832@nixpkgs.nixlore.dev>
In-Reply-To: <62289@nixpkgs.nixlore.dev>
References: <62289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62289#issuecomment-497679832
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points
- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] phases are respected

##### Possible improvements
The URL path syntax will probably go away soon, so one improvement could be to change meta.homepage to be a string. But this is for me a minor note since on deprecation it will probably result in a big treewide switch so one more place is not that bad.

But when I run the program with the flag `--version` it prints that the version is 0.0.0, I'm not sure where that comes from.

I'm guessing here, but it didn't help for me to add VERSION as build-flag or envoronment variable: https://github.com/rancher/dapper/blob/cdee59b8fa29579b357fc11cef9a597a1308f3bf/scripts/build

But I have not dug in deep to see where it's set.

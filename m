From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Wed, 29 Apr 2020 06:16:00 +0000
Message-ID: <84826.c621011189@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-621011189
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To add a datapoint: a modification to vgo2nix to obtain the full git hash and store the sha256 is enough to allow bulitings.fetchGit to be used in buildGoPackage (almost always, there are edge cases). My specific use case was to allow private repos for a project that required the versions in go.mod, and accepting the non-module dependency resolution was not an option.

So private repos like this should be fully suported in go modules. If you have a package called bar, stored at a repo at foo.git/thing/foobar, then you can put a replace directive in your go.mod file and everything should work. If buildGoModules doesn't work (and I don't see why it wouldn't since it just reuses the normal go code), let me know and I'd be happy to debug.

More details can be seen at 
https://github.com/golang/go/wiki/Modules#when-should-i-use-the-replace-directive

You may also want to set 
GOPRIVATE= since go will log your code hash + names to the transparency (sum) database otherwise.

https://github.com/golang/go/wiki/Modules#go-113

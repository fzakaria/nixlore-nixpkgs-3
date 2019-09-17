From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancing `lib.makeScope`
Date: Tue, 17 Sep 2019 21:25:10 +0000
Message-ID: <68967.c532408333@nixpkgs.nixlore.dev>
In-Reply-To: <68967@nixpkgs.nixlore.dev>
References: <68967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68967#issuecomment-532408333
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Splicing
> 
> Currently, scopes created with `lib.makeScope` are not spliced. If one member of a scope depends on another member of that same scope as a native build input, it cannot resolve that dependency directly through `callPackage`. As a workaround, I've been using `buildPackages` to indirectly resolve such dependencies (e.g. referring to `buildPackages.myScope.myPackage` from within `myScope`).

I still don't quite get what splicing is and what it's necessary for. What prevents these dependencies from being resolved through `callPackage`? In nixpkgs nobody is using `buildPackages` to set `nativeBuildInputs` either?

From: "waynr" <waynr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Mon, 09 Jul 2018 02:56:29 +0000
Message-ID: <43227.c403345908@nixpkgs.nixlore.dev>
In-Reply-To: <43227@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#issuecomment-403345908
X-GitHub-Login: waynr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it standard to use a goDeps = ./deps.nix; in go packages? 

Do you have a link to what the expected contents of `./deps.nix` would be? Based on the name, it sounds like the expectation would be that we should specify the dependencies of dnscrypt-proxy in this file which sounds wrong from the perspective of someone who spends every day writing, debugging, or otherwise interacting with go source code. Coming recently from a non-go background I know it sounds stupid/absurd but the modern convention of golang dependency management (even with `dep`) is for projects to vendor their dependencies in-repo; case in point, here is where dnscrypt-proxy keeps its dependencies: https://github.com/jedisct1/dnscrypt-proxy/tree/master/vendor

Also, for what it's worth I didn't see anything like this in the package whose example I was largely mimicking for this PR: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/version-management/git-and-tools/hub

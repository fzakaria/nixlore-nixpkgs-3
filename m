From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Mon, 24 Jun 2019 03:07:31 +0000
Message-ID: <63641.c504840250@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-504840250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, adding dependencies to `buildInputs` does it most of the time (though, here we also need to add some extra link flags).

The `withFoo` parameters are an idiom to allow easily disabling the inclusion of some dependencies because they are too big and would blow up the closure size, are unfree and would make the package unfree, or are legally questionable in some jurisdictions.

Since we sometimes do not need those libraries, we default the parameters to `null` to allow not passing them when creating the package manually. The assert is there in case someone wants to enable a dependency and forgets to pass it in. Though since packages are usually created using `callPackage`, which will pass the dependencies anyway unless manually replaced by `null`, the assertion will usually succeed.

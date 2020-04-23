From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Thu, 23 Apr 2020 23:20:55 +0000
Message-ID: <84117.c618719902@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618719902
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what you're suggesting is sort of a hybrid approach, where we use both submodules and supply system libraries.

Yes, looking at yuzu's CMake i just picked out the packages they accept from `pkgconfig`. I've already tested this locally with a hack to make their latest master compile, works perfectly fine (though it does clone the unneeded submodules). The git rev we're using doesn't have the PR needed to be able to use those, that's why i thought it'd be better to wait till we can use an updated version.

I'll switch to `fetchFromGitHub` now, and i think it should be ready to be merged after that if we don't want to use libraries from nixpkgs.

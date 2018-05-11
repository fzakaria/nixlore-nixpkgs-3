From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove lib.meta.enableIfAvailable
Date: Fri, 11 May 2018 07:56:01 +0000
Message-ID: <40255.c388290341@nixpkgs.nixlore.dev>
In-Reply-To: <40255@nixpkgs.nixlore.dev>
References: <40255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40255#issuecomment-388290341
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with this `foo.meta.available` thing if it means specifying `config.allowUnsupportedSystem` effectively breaks nixpkgs by making it do unpredictable things (which is what this `enableIfAvailable`) did.

Some Darwin user on IRC already asked/complained why they can't build `nix` anymore when they enable `allowUnsupportedSystem` as it started to build `libseccomp` and then failed.

This behaviour seriously should be reverted.

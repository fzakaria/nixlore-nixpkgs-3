From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have too many wine editions
Date: Wed, 24 May 2017 00:46:41 +0000
Message-ID: <26041.c303582323@nixpkgs.nixlore.dev>
In-Reply-To: <26041@nixpkgs.nixlore.dev>
References: <26041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26041#issuecomment-303582323
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `wineFull` is the kitchen sink for everything that can be enabled in wine
  I have no issue with making this the default, but watchers of the closure size might.
- `wineMinimal` is the smallest configuration that allows wine to compile
  I have also no issue with making this the default, but dependents of wine might.
- `wine` is the configuration we had before I factored out the config flags
  I kept it, because I didn't want to break any dependents while maintaining closure size. I haven't evaluated whether `wine` is a good balance between functionality and closure size. I thought it might be, as it has been the default for a while.
- `wine64` can, in fact, not run 32bit code
  For this, a combined variant called `wineWow` is needed with both binaries. This, in effect, doubles the closure size.
  - @edolstra has already reverted my patch making `wineWow` the default on 64bit, because of closure size
    And for good reason too: win64 support in wine is really crappy and most win64 apps won't work anyway
- `wineUnstable` and `wineStaging` are separated in the wine developer community with an explicit remark that not all `staging` patches are `unstable` candidates. I don't know the reasons for this separation, but I'd also rather not get in the middle of that discussion.

All that said, I'm all for cutting down on `top-level` wine derivations, if we can. Maybe a `winePackages` cellar is justified?

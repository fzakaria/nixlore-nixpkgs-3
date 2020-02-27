From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 27 Feb 2020 22:21:56 +0000
Message-ID: <78810.c592207891@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-592207891
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the update.sh script to get a newer mastodon version, but I get this error when trying to build mastodon 3.1.2:
```
building '/nix/store/adzyx91p9s3fb16zkln18c7vipz2qnii-mastodon-assets-3.1.2.drv'...
unpacking sources
unpacking source archive /nix/store/a7gd4jaqqafqv6qz832znxwyl57r2wvp-mastodon-patched
source root is mastodon-patched
patching sources
configuring
no configure script, doing nothing
building
yarn install v1.21.1
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
info There appears to be trouble with your network connection. Retrying...
[1/6] Validating package.json...
[2/6] Resolving packages...
[3/6] Fetching packages...
info There appears to be trouble with your network connection. Retrying...
info There appears to be trouble with your network connection. Retrying...
info There appears to be trouble with your network connection. Retrying...
info There appears to be trouble with your network connection. Retrying...
error An unexpected error occurred: "https://registry.yarnpkg.com/@babel/core/-/core-7.8.4.tgz: getaddrinfo ENOTFOUND registry.yarnpkg.com registry.yarnpkg.com:443".
info If you think this is a bug, please open a bug report with the information provided in "/build/mastodon-patched/yarn-error.log".
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
info There appears to be trouble with your network connection. Retrying...
info There appears to be trouble with your network connection. Retrying...
info There appears to be trouble with your network connection. Retrying...
builder for '/nix/store/adzyx91p9s3fb16zkln18c7vipz2qnii-mastodon-assets-3.1.2.drv' failed with exit code 1
cannot build derivation '/nix/store/46v5y9gqndyjim789kjxry1gnh3mm2pp-mastodon-3.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/46v5y9gqndyjim789kjxry1gnh3mm2pp-mastodon-3.1.2.drv' failed
```

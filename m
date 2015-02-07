From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support npm 2.0 to build npm packages
Date: Sat, 07 Feb 2015 13:09:16 +0000
Message-ID: <5787.c73363593@nixpkgs.nixlore.dev>
In-Reply-To: <5787@nixpkgs.nixlore.dev>
References: <5787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5787#issuecomment-73363593
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: the package that was requiring npm 2 did this because npm 2 uses [semver](https://github.com/npm/node-semver) 4 while npm 1 uses semver 2, [and they don't resolve dependencies the same way](http://blog.npmjs.org/post/98131109725/npm-2-0-0), especially for `0.*` versions (and this could cause dependency conflicts for certain packages assuming semver 4 behavior).

But npm2nix don't rely on npm to extract dependencies, and it currently uses semver 2 regardless of the global npm version, so injecting npm 2 in the build process don't help in any way, except muting the error message (but the dependencies are stll resolved according to semver 2 rules).

So a simple way to fix this issue would be to ignore `engineStrict` in `package.json`; the package archive have to be extracted in order to patch the `package.json`, then install package from the extraction directory.

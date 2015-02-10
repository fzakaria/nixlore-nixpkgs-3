From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Tue, 10 Feb 2015 21:53:07 +0000
Message-ID: <6234.c73791947@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-73791947
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It matters whether Node.js or io.js is used at build time, since the "binaries" will either have a Node.js or io.js shebang depending on what they were built with. One might want to use io.js in place of Node.js for all packages, and thus not depend on Node.js anywhere.

I had to apply a fix in `build-node-package.nix` since after Node.js source extraction, it was doing a `mv *node* $dest`, and io.js don't contains `node` in its archive name, so instead I search for the (assumed only) directory in CWD. It worked fine for me while building Node packages with io.js.

Also I realized I could build io.js without `which` dependency nor the Node.js `setupHook`, so I removed them.

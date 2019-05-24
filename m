From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Fri, 24 May 2019 17:57:44 +0000
Message-ID: <61760.c495732483@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495732483
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if `rules_closure` is patched out to be retrieved from the nix-store, there are more `http_archive`s triggered later on by `bazel fetch` which still trigger wrath of the sandbox.

For bazel packages to work correctly it is necessary to somehow run `bazel` fetch from outside of the sandbox, similar to how e.g. `fetchGit` is run outside of the sandbox. Is it possible at all to change the `buildBazelPackage` to support such mechanism?

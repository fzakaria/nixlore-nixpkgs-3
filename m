From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set zip_safe to false for python to avoid: "ZIP does not support timestamps before 1980"
Date: Mon, 21 Jan 2013 08:47:13 +0000
Message-ID: <270.c12488856@nixpkgs.nixlore.dev>
In-Reply-To: <270@nixpkgs.nixlore.dev>
References: <270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270#issuecomment-12488856
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we anyway use --always-unzip, we probably could use that. Though I don't know whether it would actually solve the problem.

Apart from that a solution is already in stdenv-updates: 6d928ab

The error occurs e.g. for git checkout, where the whole directory is copied into the store and all timestamps set to epoch 0, this is the equivalent to a tarball in the store. For building the package, the directory is copied into a temporary build directory and timestamps where preserved, that is not set to "now".

A temporary workaround is used by charon: https://github.com/NixOS/charon/blob/master/default.nix#L19

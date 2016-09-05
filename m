From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: cabal2nix: cannot create environment with a newer version of `brick`
Date: Mon, 05 Sep 2016 10:11:49 +0000
Message-ID: <18240.c244711025@nixpkgs.nixlore.dev>
In-Reply-To: <18240@nixpkgs.nixlore.dev>
References: <18240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18240#issuecomment-244711025
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, note that Nix doesn't resolve these kind of dependencies. Builds are functions that take their dependencies as arguments and whatever version of `brick` is passed to that function will be used for the build. In other words, the generated expression has no way of specifying any particular version of `brick`. This decision is made at the place that call that function.

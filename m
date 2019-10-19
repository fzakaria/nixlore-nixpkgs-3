From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove useless dont_clobber_environment.patch for Godot
Date: Sat, 19 Oct 2019 12:31:36 +0000
Message-ID: <66349.c544138856@nixpkgs.nixlore.dev>
In-Reply-To: <66349@nixpkgs.nixlore.dev>
References: <66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66349#issuecomment-544138856
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The looping thing is a trivial refactor… the important part is that the patch assigns where the original appends. `Environment` comes with a `PATH` and `PKG_CONFIG_PATH` that include global paths, so using an append here effectively prepends global paths to the user's path before proceeding with the build. This patch ensures that the user's paths are passed through verbatim.

I'm curious as to why you think it breaks the build. This package has of course passed tests!

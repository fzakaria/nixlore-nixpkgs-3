From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 13:45:37 +0000
Message-ID: <14454.c205811933@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205811933
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against adding `LD_LIBRARY_PATH` to the generated nix `gradle` script because it's currently unnecessary for running the built gradle.

I agree that gradle plugins with native dependencies is trickier to handle, but I don't think adding the necessary libraries to `LD_LIBRARY_PATH` in the default launcher is the right way to go.  In this case, it seems like the plugin happens to also depend on `stdenv.cc`, but it could just as easily be any arbitrary native library. The strategy can't be to add them all to the default gradle's `LD_LIBRARY_PATH`.

What's the context of the build where you would like this work? Is it using a `nix-shell` development environment? Can the recommended practice in those cases just be to add a `shellHook` which sets `LD_LIBRARY_PATH` appropriately for the native plugin dependencies which the build ends up pulling in?

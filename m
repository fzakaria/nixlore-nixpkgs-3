From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init
Date: Sun, 15 Apr 2018 16:25:43 +0000
Message-ID: <33691.c381419032@nixpkgs.nixlore.dev>
In-Reply-To: <33691@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691#issuecomment-381419032
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgertm and @andreivolt like I mentioned in andreivolt's PR, that lumo 1.8.0 was built and released with node 9.2.0, the 1.8.0-beta was probably in 8_x. But I don't think it should matter.

After trying to build lumo with boot, I can't see a way to prevent those http calls that boot wants to make before starting the build, not to mention the yarn calls and nexe's call to V8 snapshots. So it would probably mean a long list of sha256/url tuplest to download all the classpath dependencies for boot and lumo's dependencies. To me the patchelf sounds good, in that if it works it would be the cleanest way to solve this.

Let me see if it makes sense to use npm2nix and use the entrypoint file lumo.js, it could solve the problems for some distros, as well as seeing if you're useing patchelf correctly aiming at the right libc/libc ++ for the build-id in the nix store. If success, I'll make a PR to your branch.

added: it makes no sense to use the npm2nix as we wouldn't have control which zip file it decides to download :) but at least what won't work is to allow this on all platforms, we could support `x86_64-linux` and `x86_64-darwin`, but then we'd have to target the corresponding binaries. Nexe has arm and 32 bit comilations options, but lumo isn't being released for them, so we probably shouldn't support them on nixpkgs.

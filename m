From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Always export environment variables for binutils
Date: Tue, 19 Dec 2017 17:27:53 +0000
Message-ID: <27415.c352828926@nixpkgs.nixlore.dev>
In-Reply-To: <27415@nixpkgs.nixlore.dev>
References: <27415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27415#issuecomment-352828926
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej my original goal was to end up always prefixing all tools with their target platforms (wrapper script only for multi-platform tools). I think the current design makes more sense with that objective.

Yours probably would be epitomized with instead prefixing the binaries with `build-` and `target-`, which would also work, and avoid a lot of the of the `add-flags.sh` and `role` craziness. But it would mean that `buildPackages.buidlPackges.my_compiler` (e.g. `buildPackages.stdenv.cc`) would not work.

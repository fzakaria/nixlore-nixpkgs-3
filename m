From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching packages that ship a configure script requires significant overrides
Date: Sat, 04 Nov 2017 10:05:56 +0000
Message-ID: <31236.c341885448@nixpkgs.nixlore.dev>
In-Reply-To: <31236@nixpkgs.nixlore.dev>
References: <31236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31236#issuecomment-341885448
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe our policy for making upstream packages should be that we always use the "full" build toolchain (e.g. running autoconf ourselves instead of relying on the upstream-pre-generated `./configure`)?

I believe this would also help when overriding the `src` from an upstream tarball to an upstream git repository and have things still work, as upstream git repositories often don't carry pre-generated `./configure` scripts.

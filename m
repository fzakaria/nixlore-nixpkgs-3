From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't add HOSTCC to PATH during build
Date: Mon, 12 Feb 2018 18:26:43 +0000
Message-ID: <34882.c365015596@nixpkgs.nixlore.dev>
In-Reply-To: <34882@nixpkgs.nixlore.dev>
References: <34882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34882#issuecomment-365015596
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat So the thing is, though, it's sketch to *not* have the `depsBuildBuild` because then that C compiler's wrapper doesn't have its setup hook run. If the build tools built on the fly need external libraries, problems will ensure.

How about we define `HOSTCC=` and `CC=` using absolute path so there's no clobbering ever? FWIW, I already want to do this system-wide, too. `nix-shell` development is still a bit awkward with the PATH clobbering, but maybe we can fix that separately.

From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Thu, 06 Nov 2014 17:54:27 +0000
Message-ID: <4855.c62021464@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-62021464
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could drop the 'build' of 'buildInputs', then use GNU prefixes when cross-building:

| current | renamed |
| --- | --- |
| buildInputs | inputs |
| nativeBuildInputs | buildInputs |
| propagatedBuildInputs | propagatedInputs, hostInputs? |
| propagatedNativeBuildInputs | propagatedBuildInputs |

I'm not certain I understand the comment in https://github.com/NixOS/nixpkgs/blob/5ad448df3a8848ed870b1efafefd5166eaacd2c7/pkgs/stdenv/adapters.nix#L102, since the code applies to all inputs and not just dynamic libraries, but maybe propagateInputs could be hostInputs since it contains all the host dependencies when cross-building. It's also used for things like perl library dependencies, which makes some small amount of sense when called hostInputs.

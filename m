From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: do not add /nix/store in the tar stream
Date: Sat, 14 Apr 2018 06:54:21 +0000
Message-ID: <34939.c381308661@nixpkgs.nixlore.dev>
In-Reply-To: <34939@nixpkgs.nixlore.dev>
References: <34939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34939#issuecomment-381308661
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this because you must not read `/nix/store` at image creation. Basically, the `/nix/store` is not immutable and tar fails if `/nix/store` is modified during taring. It is more detailed in #34137.

We are also facing the user permission problem that is addressed in https://github.com/NixOS/nixpkgs/pull/38837.

I also think we should add a test regarding user permissions.

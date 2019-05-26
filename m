From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sun, 26 May 2019 07:43:12 +0000
Message-ID: <9415.c495977467@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-495977467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling other libs via the C linker does cause issues sometimes, so it really helps to minimize the set;  glibc libs actually provide very high level of compatibility (at least in the direction of increasing the version between build-time and run-time), but some libGL pull even libstdc++ or libwayland IIRC and these do cause problems occasionally if the versions differ significantly (they tend to have good ABI versioning, so the error should be loud and clear at least).

I'm afraid my GL knowledge is very low; I don't really have an idea about difference between (in)direct variants. _I started my nixpkgs GL involvement in a time when there were only 5-10 active contributors in whole nixpkgs._

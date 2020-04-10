From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Fri, 10 Apr 2020 13:32:14 +0000
Message-ID: <73919.c612029854@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612029854
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would very much like to NOT disable `-g` builds, which would make `dontStrip` surprisingly not work.

I have had various protobuf related crashes, and using `dontStrip` helps to quickly investigate that in production (especially due to protobufs reliance on 32-bit `int`s that can silently overflow and corrupt data, see https://github.com/protocolbuffers/protobuf/issues/5285 and https://github.com/google/proto-lens/issues/249). Making `dontStrip` work only sometimes would be detrimental in my opinion.

Alternative suggestion:

Both the issue description and @doronbehar's post above suggest that this problem exists only on Darwin, and that on Linux the closure is not big. Could we make this change a Darwin-only workaroud?

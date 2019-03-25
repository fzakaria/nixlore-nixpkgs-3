From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Mon, 25 Mar 2019 17:21:35 +0000
Message-ID: <56540.c476297575@nixpkgs.nixlore.dev>
In-Reply-To: <56540@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-476297575
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 this could probably go in, the only things left would be:
1. maybe put the `llvm-config` shim somewhere else so other packages might use it (https://github.com/NixOS/nixpkgs/pull/56540#discussion_r267405691), don't know what to do here
2. map `armv7l -> armv7` in the rust ecosystem to be able to build `pkgsCross.armv7l-hf-multiplatform` but maybe that should go in another PR? I'm not super sure how i'd do the mapping.

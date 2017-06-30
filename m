From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Fri, 30 Jun 2017 09:52:38 +0000
Message-ID: <26970.c312226388@nixpkgs.nixlore.dev>
In-Reply-To: <26970@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#issuecomment-312226388
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# motivation for dropping cargo 

@bennofs one original motivation for `nixcrates` was to be able to describe dependencies in nix like this:

    buildInputs = with allCrates; [ tar filetime libc xattr ]; 

one is also able to pick a specific version of a crate using `nixcrates`.

# post mortem

turns out that `cargo2nix` wouldn't help in this regard and it is good that you asked this question. i have to think about this much more. one problem with `cargo2nix`, as with all these tools, like `yarn2nix`, is that we can't use nix to evaluate them but have to do that manually. 

maybe we can do something with https://github.com/shlevy/nix-exec to be able to call `cargo2nix` from a shell and then extend the dependencies. will report back when i gave this more thought.

From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo Build is broken
Date: Fri, 24 Jul 2015 12:03:51 +0000
Message-ID: <8966.c124499808@nixpkgs.nixlore.dev>
In-Reply-To: <8966@nixpkgs.nixlore.dev>
References: <8966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8966#issuecomment-124499808
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your code is almost correct. You need to remove `cargoSnapshot.cargo` and `rustPlatform.rustc` from `buildInputs`, because `buildRustPackage` already does that implicitly.

Regarding `depsSha256`, currently there isn't a good way to calculate it. What I do is to just put a valid but incorrect hash there (for example, taking an existing hash and replacing the last character with a zero), and then try to build. Nix will then tell you that your hash is incorrect, and it will tell you the correct one.

I will look into the `cargo` build failure.

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell eats all avaliable ram for a certain derivation
Date: Wed, 22 Jan 2020 20:10:23 +0000
Message-ID: <78202.c577363902@nixpkgs.nixlore.dev>
In-Reply-To: <78202@nixpkgs.nixlore.dev>
References: <78202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78202#issuecomment-577363902
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would avoid importing a copy of nixpkgs from a function that is evaluated in calculating the fixed point. Try moving the import into a `let ... in` block from out of the function. This should at least improve the performance.

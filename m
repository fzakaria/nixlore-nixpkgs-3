From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1, patch fix
Date: Tue, 12 Sep 2017 15:41:28 +0000
Message-ID: <29020.c328893114@nixpkgs.nixlore.dev>
In-Reply-To: <29020@nixpkgs.nixlore.dev>
References: <29020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29020#issuecomment-328893114
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could add a check for `if __file__.startswith('/nix/store')`, module the `storeDir` Nix argument which would need to be propagated through for correctness. I don't think we can reference the final output path (which is safer) without causing a recursion/self-reference error.

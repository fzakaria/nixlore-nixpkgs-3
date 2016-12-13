From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build cache is somehow invalidated when using a GitHub channel link
Date: Tue, 13 Dec 2016 17:21:44 +0000
Message-ID: <21124.c266802319@nixpkgs.nixlore.dev>
In-Reply-To: <21124@nixpkgs.nixlore.dev>
References: <21124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21124#issuecomment-266802319
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me (Nix on Linux in an almost-NixOS setting) `.zip` file just doesn't work because Nix wants to interpret it as a tarball.

I would consider checking line endings at that point — a zip archive could have CRLF instead of just CR somewhere…

Could you try running 
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/497e6d2f1d149f5fbe004e15fe8c384eed993943.zip nix-instantiate -A nixops

NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/497e6d2f1d149f5fbe004e15fe8c384eed993943.tar.gz nix-instantiate -A nixops
```
and upload the resulting `.drv` files somewhere (I guess they are different)? Or just check them for line ending mismatch (should be easy in the escaped form).

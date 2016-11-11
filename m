From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saxonb: Use sha256
Date: Fri, 11 Nov 2016 16:45:03 +0000
Message-ID: <20333.c259999634@nixpkgs.nixlore.dev>
In-Reply-To: <20333@nixpkgs.nixlore.dev>
References: <20333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20333#issuecomment-259999634
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I'm really just going by what nix outputs by default in the case of a failed hash, since that's how most of us compute the hash for packages. I'm not going to stop you from using sha512, but the faster thing doesn't really seem like a real issue (like, are you really running thousands of these a second?) and is less usable: longer strings of human-unpleasant nonsense for no security benefit, with our tooling defaulting to a different scheme.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell can't be run
Date: Tue, 11 Feb 2020 21:03:06 +0000
Message-ID: <79800.c584850073@nixpkgs.nixlore.dev>
In-Reply-To: <79800@nixpkgs.nixlore.dev>
References: <79800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79800#issuecomment-584850073
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this as expected behavior. The `nix-shell` is meant to provide an environment identical to the one used for `nix-build`, which means bash is used.

For what you seem to want to do, use `nix run` instead, e.g.:
```
nix run nixpkgs.python3
```

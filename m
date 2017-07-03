From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualenvwrapper hurts the $PATH
Date: Mon, 03 Jul 2017 08:08:26 +0000
Message-ID: <26982.c312578089@nixpkgs.nixlore.dev>
In-Reply-To: <26982@nixpkgs.nixlore.dev>
References: <26982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26982#issuecomment-312578089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
export PATH="$PATH:\$PATH"
````
`$PATH` is taken from the derivation and that includes all build-dependencies. This is a bug. All it needs is `/nix/store/....-python.../bin`.

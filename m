From: "jdagilliland" <jdagilliland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack setup` fails to compile a sanity check
Date: Wed, 11 Jan 2017 00:50:26 +0000
Message-ID: <21744.c271745267@nixpkgs.nixlore.dev>
In-Reply-To: <21744@nixpkgs.nixlore.dev>
References: <21744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21744#issuecomment-271745267
X-GitHub-Login: jdagilliland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But my `stack` executable comes from Nix:
```
-> % readlink -f $(which stack)
/nix/store/ic8kcv1sanm922h9xq75x52p51gqm0i5-stack-1.3.2/bin/stack
```
And as you can see from the original traceback, my `ld` executable comes from Nix too, and I have libgmp installed in Nix.

I guess my real question is: given that I can get gmp inside a Nix-shell, how can I make the same resource available to tools I use under Nix, without being inside a Nix-shell.

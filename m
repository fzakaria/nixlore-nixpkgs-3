From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 21:41:32 +0000
Message-ID: <18801.c248751560@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-248751560
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winksaville i admit this is not intuitive because the `or` is quite different from the logic `||`:

```
nix-repl> { x = false; }.x or true
false

nix-repl> { x = false; }.x or false
false

nix-repl> { x = false; }.y or true
true

nix-repl> { x = false; }.y or false
false
```

while the logic `||` yields:

```
nix-repl> { x = false; }.y || true
error: attribute ‘y’ missing, at (string):1:1

nix-repl> { x = false; }.y || false
error: attribute ‘y’ missing, at (string):1:1
```

The proposal was only to remove it to test the patch locally and fix the patch. Of cource you should not commit the _removed_ `optional` :wink:

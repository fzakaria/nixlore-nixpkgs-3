From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Sun, 06 May 2018 21:32:37 +0000
Message-ID: <40039.c386916772@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-386916772
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok sorry forgot, that you probably need to do this:

```
$ nix-shell -p gpgme stack --run 'stack install bindings-gpgme'
```

Which is working for me at least.

Alternatively, you should be able to call stack with the --nix arg. (Sadly it does not work currently with GHCJS):

```
$ stack build --nix
```

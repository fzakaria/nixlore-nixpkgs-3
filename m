From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get nix-writers into nixpkgs
Date: Wed, 28 Nov 2018 19:01:33 +0000
Message-ID: <49290.c442564997@nixpkgs.nixlore.dev>
In-Reply-To: <49290@nixpkgs.nixlore.dev>
References: <49290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290#issuecomment-442564997
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need better criteria of where this can be used. Is this intended for internal use within Nixpkgs? If so, we need some usages inside the tree. If not, why not just release this as a separate repo? I just don't think we have a good enough use for this right now.

Also, it critically doesn't support external files, which seems pretty important. You can kind of "fake" it with something like:

```
writeBash "examples" (builtins.readFile ./example.sh)
```

But this just reads the file and writes it back to the store twice! Anyway, this seems like something that is an interesting use of Nix, but should be left out of Nixpkgs.

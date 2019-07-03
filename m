From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 14:42:14 +0000
Message-ID: <64209.c508123221@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-508123221
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I think debian's threat model, as well as the one I'm envisioning, is basically something like:

```sh
#!/bin/sh
# (in /whatever/foo.sh)
exec bar
```

And then the user U having access to `sudo /whatever/foo.sh`.

In this model, with $PATH user-controlled, U would be able to execute anything as root by naming it `bar` and prepending its dir to $PATH. While, with $PATH root-controlled (ie. with this patch), U can execute only the root-expected `bar`.

Now, if `/whatever/foo.sh` were calling `nix-shell`, then it would potentially open up some more ways to bypass things by U, but the point is so long as `/whatever/foo.sh` isn't explicitly calling `nix-shell`, it won't allow the user to run whatever-they-want :)

From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong documentation for non-free packages
Date: Wed, 16 Oct 2019 23:32:30 +0000
Message-ID: <67830.c542933255@nixpkgs.nixlore.dev>
In-Reply-To: <67830@nixpkgs.nixlore.dev>
References: <67830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67830#issuecomment-542933255
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that you shouldn't have to apply `builtins.parseDrvName` to `pkg.pname`, as the latter already is the package name without the version suffix.

So, for the example from the documentation, this should suffice:
```nix
{
  allowUnfreePredicate = (pkg: builtins.elem
    pkg.pname [
      "flashplayer"
      "vscode"
    ]);
}
```

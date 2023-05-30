From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Tue, 30 May 2023 08:31:05 +0000
Message-ID: <44426.c1567999076@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1567999076
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WizardUli It looks like `withPackages` doesn't pick up the overriden `python3.pkgs`, instead it keeps referring to `pythonPackages` from the `let` block:

https://github.com/NixOS/nixpkgs/blob/2ad9cc7792ef1c245f44192ea3a6e176b05b329e/pkgs/development/interpreters/python/default.nix#L100-L101

(although I don't understand how `passthruFun` works and how it would be updated to pick up an overriden `pkgs`)

I've had success with this kind of usage:
```
    (python3.withPackages (_: with python3.pkgs; [
      solidpython2
    ]))
```

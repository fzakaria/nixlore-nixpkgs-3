From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Sat, 25 Jul 2020 18:12:58 +0000
Message-ID: <79877.c663884783@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-663884783
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am conflicted. With the recent error message enhancements in https://github.com/NixOS/nix/pull/3773, the error without this change now looks like
```
error: --- TypeError ------------------------------------------------------------------------------------------------------- nix-instantiate
at: (69:16) in file: /home/infinisil/src/nixpkgs/lib/customisation.nix

    68|     let
    69|       result = f origArgs;
      |                ^
    70|

anonymous function at /home/infinisil/src/nixpkgs/pkgs/tools/text/ripgrep/default.nix:1:1
  called without required argument 'fetchFromGitHud'
```

Which while pretty, doesn't actually help very much, and I doubt the error message proposal can help with that without major complexity as described in https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-586766416 and co.

With this PR, the error looks like
```
error: --- ThrownError ----------------------------------------------------------------------------------------------------- nix-instantiate
Function called without required argument "fetchFromGitHud"
  at /home/infinisil/src/nixpkgs/pkgs/tools/text/ripgrep/default.nix:2,
  did you mean "fetchFromGitHub" or "fetchFromGithub"?
```

Which is not as pretty, but actually helps more with the error. So I think it would still be a good idea to merge this, because other than the error messages in unstable being prettier, nothing changed.

Thoughts?

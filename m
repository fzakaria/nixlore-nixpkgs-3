From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 09:07:12 +0000
Message-ID: <608362.rc5072141321@nixpkgs.nixlore.dev>
In-Reply-To: <608362.patch.c035425f9bb3@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev> <608362.patch.c035425f9bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362#discussion_r5072141321
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228090712.gAVjZPMjpbLGlz7OAsbyKnZGHWi4q5pfSDQx3ztVQ5U@z>

> diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix

So nice additions:

```suggestion
  buildInputs = [ remctl-c ];
  
  pythonImportsCheck = [ "remctl" ];

  nativeCheckInputs = [ unittestCheckHook ];

  unittestFlags = [
    "--pattern=*_test.py"
    "-v"
  ];
```

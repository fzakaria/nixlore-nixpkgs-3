From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install and use run-clang-tidy.py?
Date: Mon, 19 Jan 2026 14:05:30 +0000
Message-ID: <33386.c3768505372@nixpkgs.nixlore.dev>
In-Reply-To: <33386@nixpkgs.nixlore.dev>
References: <33386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33386#issuecomment-3768505372
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`run-clang-tidy` can be installed with the `libclang` package.

To avoid the errors about failing to import system headers, I used to following workaround:
```nix
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
  ];
```

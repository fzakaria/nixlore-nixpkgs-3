From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Tue, 19 Apr 2016 15:57:23 +0000
Message-ID: <14695.c211993165@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-211993165
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I created the PR for #14447 , there was no error. However, now that it has been merged I get the same error message, when trying to `nix-env -iA nixpkgs.vscode`:

```
code: error while loading shared libraries: libpangocairo-1.0.so.0: cannot open shared object file: No such file or directory
```

Could this be related to the error described here? If so, what is the solution?

Update:
`electron` seems to be broken too, when trying to `nix-env -iA nixpkgs.electron`:

```
building path(s) ‘/nix/store/...-user-environment’
Wide character in die at /nix/store/...-buildenv.pl line 79.
collision between ‘/nix/store/...-vscode-0.10.10/bin/content_shell.pak’ and ‘/nix/store/...-electron-0.36.2/bin/content_shell.pak’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```

Update2:
Aha seems like to fix this `buildEnv` has to be replaced with `makeLibraryPath`, as shown in 0c5ed43cd44893ef860e468c7fbcfaa0b0b006a6.

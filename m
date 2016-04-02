From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Remove pkgs aliases
Date: Sat, 02 Apr 2016 18:05:13 +0000
Message-ID: <14398.c204767065@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398#issuecomment-204767065
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat You can run the static analysis by checking out the `security-updates` branch from my repository.  Then you can run the static analysis with the following command:

```
$ nix-instantiate ./pkgs/test/security/static-analaysis.nix --eval-only --show-trace
```

Take care, this command take quite some time, and it is quite verbose as well, so you might want to redirect the output into a file.

This branch aims at fixing issues which are like `alias-original: generation 1`, which are easily fixable in `all-packages.nix`. They are a few others which need more thinking, but leave them aside for the moment.

Then, I guess you can make a pull request to the `remove-pkgs-aliases` branch [2] in my repository, and it should appear here as soon as I merge it.

[1] https://github.com/nbp/nixpkgs-2/tree/security-updates
[1] https://github.com/nbp/nixpkgs-2/tree/remove-pkgs-aliases

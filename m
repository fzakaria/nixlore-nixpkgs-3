From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.3.1
Date: Sun, 20 Oct 2019 20:42:52 +0000
Message-ID: <71453.c544290656@nixpkgs.nixlore.dev>
In-Reply-To: <71453@nixpkgs.nixlore.dev>
References: <71453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71453#issuecomment-544290656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why ofborg isn't eval'ing, but
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71453
1 package were build:
kustomize
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71453]$ nix path-info -Sh ./results/kustomize
/nix/store/gkx8lr68d17ilg96mzql2mlan8a6k9h0-kustomize-3.3.1       58.3M
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71453]$ tree ./results/kustomize
./results/kustomize
└── bin
    └── kustomize

1 directory, 1 file
```
which matches:
```
[13:42:09] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A kustomize
these paths will be fetched (6.73 MiB download, 28.64 MiB unpacked):
  /nix/store/9wb349r8bkgs608j6b0r41dvzx7pbl6z-kustomize-3.1.0
copying path '/nix/store/9wb349r8bkgs608j6b0r41dvzx7pbl6z-kustomize-3.1.0' from 'https://cache.nixos.org'...
/nix/store/9wb349r8bkgs608j6b0r41dvzx7pbl6z-kustomize-3.1.0
[13:42:15] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ tree ./result
./result
└── bin
    └── kustomize

1 directory, 1 file
```

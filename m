From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 1.6.2 -> 1.6.3
Date: Fri, 08 Nov 2019 08:34:30 +0000
Message-ID: <73016.r314050377@nixpkgs.nixlore.dev>
In-Reply-To: <73016@nixpkgs.nixlore.dev>
References: <73016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73016#pullrequestreview-314050377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind changing the outputs of podman to:
```
outputs = [ "out" "man" ];
```
nothing actually gets written to the outPath but:
```
$ tree ./result
./result
└── nix-support
    └── propagated-build-inputs

1 directory, 1 file
[00:34:06] jon@jon-desktop /home/jon/projects/nixpkgs (fix-isort)
$ realpath ./result
/nix/store/dp6gv8r80rycxx4ryzf8w1v6v093jygx-podman-1.6.3
```

From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #7279, attribute interpreterName missing
Date: Sun, 31 May 2015 23:59:56 +0000
Message-ID: <7691.c107261081@nixpkgs.nixlore.dev>
In-Reply-To: <7691@nixpkgs.nixlore.dev>
References: <7691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7691#issuecomment-107261081
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this same issue by changing:

```
nixpkgs http://nixos.org/channels/nixpkgs-unstable
```

to:

```
nixos https://nixos.org/channels/nixos-unstable
```

using:

```
nix-channel --remove nixpkgs

nix-channel --add https://nixos.org/channels/nixos-unstable nixos
```

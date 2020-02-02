From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sun, 02 Feb 2020 19:17:35 +0000
Message-ID: <79068.c581167233@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581167233
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea: If someone implements the ability to load data.zip from a custom location, the binary could be factored out into a separate derivation, which might be redistributable.

```
/nix/store/...-data.zip             definitely unfree
/nix/store/...-vvvvvv-full-bin-...  unfreeRedistributable
/nix/store/...-vvvvvv-full-...      unfree, I think
```

The last of the three derivations would simply be a wrapper script that calls vvvvvv-bin with the right assets.

```
#!/bin/sh
${vvvvvvBin}/bin/VVVVVV --assets ${dataZip}
```

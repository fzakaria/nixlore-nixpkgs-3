From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron*: refactor 4+ to common expression, add 7 and 8, updates
Date: Tue, 04 Feb 2020 04:42:24 +0000
Message-ID: <79192.rc374471692@nixpkgs.nixlore.dev>
In-Reply-To: <79192.patch.8e8285d9ca9c@nixpkgs.nixlore.dev>
References: <79192@nixpkgs.nixlore.dev> <79192.patch.8e8285d9ca9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79192#discussion_r374471692
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/print-hashes.sh b/pkgs/development/tools/electron/print-hashes.sh
> @@ -19,11 +19,15 @@ SYSTEMS=(
>      [x86_64-darwin]=darwin-x64
>  )
>  
> +hashfile="$(nix-prefetch-url --print-path "https://github.com/electron/electron/releases/download/v${VERSION}/SHASUMS256.txt" 2>/dev/null|tail -n1)"

```suggestion
hashfile="$(nix-prefetch-url --print-path "https://github.com/electron/electron/releases/download/v${VERSION}/SHASUMS256.txt" 2>/dev/null| tail -n1)"
```

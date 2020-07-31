From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Fri, 31 Jul 2020 19:44:59 +0000
Message-ID: <81840.rc463799242@nixpkgs.nixlore.dev>
In-Reply-To: <81840.rc463774258@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.rc463774258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r463799242
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  patches = [(fetchpatch {
> +    url = "https://github.com/rerrahkr/BambooTracker/commit/45346ed99559d44c2e32a5c6138a0835b212e875.patch";
> +    sha256 = "1xkiqira1kpcqkacycy0y7qm1brhf89amliv42byijl4palmykh2";
> +  })];
> +
> +  postPatch = "cd BambooTracker";
> +
> +  # sourceRoot = "source/BambooTracker";

Makes patch from GitHub commit fail.

```
patching sources
applying patch /nix/store/05w1rpcw9j4y1wik5bqblhc4vnzhmdkv-45346ed99559d44c2e32a5c6138a0835b212e875.patch
can't find file to patch at input line 3
```
